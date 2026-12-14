<?php

namespace tennano\osl\service;

class league_manager
{
    public const MAX_EXTENSION_DAYS = 14;

    protected $db;
    protected $leagues_table;
    protected $competitions_table;
    protected $results_table;

    public function __construct(
        \phpbb\db\driver\driver_interface $db,
        string $leagues_table,
        string $competitions_table,
        string $results_table
    ) {
        $this->db = $db;
        $this->leagues_table = $leagues_table;
        $this->competitions_table = $competitions_table;
        $this->results_table = $results_table;
    }

    /** Each round is a full calendar month in the Europe/Warsaw time zone. */
    public function generate_rounds(int $start_timestamp, int $duration_months): array
    {
        $months = [1 => 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
        $zone = new \DateTimeZone('Europe/Warsaw');
        $start = (new \DateTimeImmutable('@' . $start_timestamp))->setTimezone($zone);
        // Normalize even historical start dates to the first of their month.
        // First-of-month arithmetic handles February, leap years and year changes.
        $base = $start->modify('first day of this month')->setTime(0, 0, 0);
        $boundaries = [];
        for ($i = 0; $i <= $duration_months; $i++)
        {
            $boundaries[$i] = $base->modify('+' . $i . ' months');
        }
        $rounds = [];
        for ($i = 0; $i < $duration_months; $i++)
        {
            $from = $boundaries[$i];
            $to = $boundaries[$i + 1]->modify('-1 second');
            $rounds[$i + 1] = [
                'index' => $i + 1,
                'label' => $months[(int) $from->format('n')] . ' ' . $from->format('Y'),
                'full_date' => $from->format('d.m.Y') . ' – ' . $to->format('d.m.Y'),
                'start_ts' => $from->getTimestamp(),
                'end_ts' => $to->getTimestamp(),
            ];
        }
        return $rounds;
    }

    /**
     * The current round is open while it is running. For up to seven extra
     * calendar days after a round ends, that round can also be submitted as
     * the previous round. This includes the final round of the league.
     */
    public function get_submission_periods(array $league, int $now): array
    {
        $rounds = $this->generate_rounds((int) $league['start_date'], (int) $league['duration_months']);
        $current = $this->get_round_index_for_date($now, (int) $league['start_date'], (int) $league['duration_months']);
        $previous = 0;
        $extra_days = max(0, min(self::MAX_EXTENSION_DAYS, (int) ($league['extension_days'] ?? 0)));
        if ($extra_days > 0)
        {
            $zone = new \DateTimeZone('Europe/Warsaw');
            foreach ($rounds as $index => $round)
            {
                $next_start = (int) $round['end_ts'] + 1;
                $end_grace = (new \DateTimeImmutable('@' . $next_start))
                    ->setTimezone($zone)
                    ->modify('+' . $extra_days . ' days')
                    ->getTimestamp();
                if ($now >= $next_start && $now < $end_grace)
                {
                    $previous = (int) $index;
                    break;
                }
            }
        }

        return ['current' => $current, 'previous' => $previous, 'rounds' => $rounds];
    }

    public function get_round_index_for_date(int $result_timestamp, int $start_timestamp, int $duration_months): int
    {
        foreach ($this->generate_rounds($start_timestamp, $duration_months) as $index => $round)
        {
            if ($result_timestamp >= $round['start_ts'] && $result_timestamp <= $round['end_ts'])
            {
                return $index;
            }
        }
        return 0;
    }

    public function get_league_by_topic(int $topic_id): ?array
    {
        $sql = 'SELECT * FROM ' . $this->leagues_table . ' WHERE ' . $this->db->sql_in_set('topic_id', [$topic_id]);
        $res = $this->db->sql_query($sql);
        $league = $this->db->sql_fetchrow($res);
        $this->db->sql_freeresult($res);
        if (!$league)
        {
            return null;
        }
        // Old installations stored a list of allowed groups. New installations
        // store a boolean in the same TEXT column, without requiring a migration.
        $group_option = json_decode((string) $league['groups_enabled'], true);
        $league['groups_enabled'] = is_array($group_option)
            ? !empty($group_option)
            : ($group_option === true);
        $league['competitions'] = $this->get_competitions((int) $league['league_id']);
        return $league;
    }

    /**
     * Order changes by real save time, independently of the displayed OSL clock.
     * Historical rows fall back to phpBB timestamps without inventing an actor.
     */
    protected function result_update_sql(int $league_id, bool $per_competition): string
    {
        return 'SELECT r.competition_id, r.post_id, r.result_id, r.user_id, r.result_actor_id, r.result_change_kind,
                u.username, actor.username AS actor_username,
                CASE WHEN r.result_updated_at > 0 THEN r.result_updated_at WHEN p.post_edit_time > p.post_time THEN p.post_edit_time ELSE p.post_time END AS updated_at,
                CASE WHEN r.result_saved_at > 0 THEN r.result_saved_at WHEN p.post_edit_time > p.post_time THEN p.post_edit_time ELSE p.post_time END AS saved_at
            FROM ' . $this->results_table . ' r
            JOIN ' . POSTS_TABLE . ' p ON p.post_id = r.post_id
            LEFT JOIN ' . USERS_TABLE . ' u ON u.user_id = r.user_id
            LEFT JOIN ' . USERS_TABLE . ' actor ON actor.user_id = r.result_actor_id
            WHERE ' . $this->db->sql_in_set('r.league_id', [$league_id]) . '
            ORDER BY ' . ($per_competition ? 'r.competition_id, ' : '') . 'saved_at DESC, r.result_saved_usec DESC, r.post_id DESC, r.result_id DESC';
    }

    public function get_results_updated_at(int $league_id): ?\DateTimeImmutable
    {
        $res = $this->db->sql_query_limit($this->result_update_sql($league_id, false), 1);
        $row = $this->db->sql_fetchrow($res);
        $this->db->sql_freeresult($res);
        $timestamp = (int) ($row['updated_at'] ?? 0);
        return $timestamp > 0
            ? (new \DateTimeImmutable('@' . $timestamp))->setTimezone(new \DateTimeZone('Europe/Warsaw'))
            : null;
    }

    /** Most recent surviving result change, with actor and owner. */
    public function get_competition_results_updated_at(int $league_id): array
    {
        $res = $this->db->sql_query($this->result_update_sql($league_id, true));
        $updated = [];
        $timezone = new \DateTimeZone('Europe/Warsaw');
        while ($row = $this->db->sql_fetchrow($res))
        {
            $competition_id = (int) $row['competition_id'];
            $timestamp = (int) $row['updated_at'];
            if ($timestamp > 0 && !isset($updated[$competition_id]))
            {
                $updated[$competition_id] = [
                    'date' => (new \DateTimeImmutable('@' . $timestamp))->setTimezone($timezone),
                    'username' => (string) ($row['username'] ?? ''),
                    'user_id' => (int) $row['user_id'],
                    'actor_id' => (int) $row['result_actor_id'],
                    'actor_username' => (string) ($row['actor_username'] ?? ''),
                    'kind' => (int) $row['result_change_kind'],
                ];
            }
        }
        $this->db->sql_freeresult($res);
        return $updated;
    }

    /** Shared localized text for forum, PDF and CSV. */
    public function format_competition_update(array $update, \phpbb\language\language $language): string
    {
        $unknown = $language->lang('OSL_UNKNOWN_RESULT_USER');
        $owner = $update['username'] !== '' ? $update['username'] : $unknown;
        $actor = $update['actor_username'] !== '' ? $update['actor_username'] : $unknown;
        $date = $update['date']->format('d.m.Y');
        $time = $update['date']->format('H:i');
        $own = $update['actor_id'] === $update['user_id'];
        if ($update['kind'] === 1)
        {
            return $own
                ? $language->lang('OSL_COMPETITION_ADDED', $actor, $date, $time)
                : $language->lang('OSL_COMPETITION_ADDED_OTHER', $actor, $owner, $date, $time);
        }
        if ($update['kind'] === 2)
        {
            return $own
                ? $language->lang('OSL_COMPETITION_EDITED_OWN', $actor, $date, $time)
                : $language->lang('OSL_COMPETITION_EDITED_OTHER', $actor, $owner, $date, $time);
        }
        return $language->lang('OSL_COMPETITION_UPDATED', $date, $time, $owner);
    }

    public function get_competitions(int $league_id): array
    {
        $sql = 'SELECT * FROM ' . $this->competitions_table . ' WHERE league_id = ' . $league_id . ' ORDER BY sort_order ASC, competition_id ASC';
        $res = $this->db->sql_query($sql);
        $items = [];
        while ($row = $this->db->sql_fetchrow($res))
        {
            $row['fields_schema'] = json_decode($row['fields_schema'], true) ?: [];
            $options = json_decode($row['standings_options'] ?? '', true);
            $row['standings_options'] = standings_options::normalize(is_array($options) ? $options : []);
            $items[(int) $row['competition_id']] = $row;
        }
        $this->db->sql_freeresult($res);
        return $items;
    }

    /** Whether a discipline has at least one series with an inner-ten counter. */
    public function competition_has_tenx(array $competition): bool
    {
        foreach ($competition['fields_schema'] as $field)
        {
            if (!empty($field['ten_x_enabled']))
            {
                return true;
            }
        }
        return false;
    }

    /** Returns competition_id => standings. Independent scores and ranking per competition. */
    public function get_league_standings(array $league): array
    {
        $players = [];
        foreach ($league['competitions'] as $competition_id => $competition)
        {
            $players[$competition_id] = [];
        }
        $sql = 'SELECT r.*, u.username, u.user_colour, p.post_id AS visible_post_id
            FROM ' . $this->results_table . ' r
            LEFT JOIN ' . USERS_TABLE . ' u ON r.user_id = u.user_id
            LEFT JOIN ' . POSTS_TABLE . ' p ON p.post_id = r.post_id
                AND p.topic_id = ' . (int) $league['topic_id'] . '
                AND p.post_visibility = ' . ITEM_APPROVED . '
            WHERE r.league_id = ' . (int) $league['league_id'] . '
            ORDER BY r.result_id ASC';
        $res = $this->db->sql_query($sql);
        while ($row = $this->db->sql_fetchrow($res))
        {
            $comp_id = (int) $row['competition_id'];
            if (!isset($players[$comp_id]))
            {
                continue;
            }
            // Ranking is per user and discipline, never per club/group.
            $key = (int) $row['user_id'];
            if (!isset($players[$comp_id][$key]))
            {
                $players[$comp_id][$key] = [
                    'user_id' => (int) $row['user_id'],
                    'username' => $row['username'] ?: 'Deleted user',
                    'user_colour' => $row['user_colour'] ?: '',
                    'group' => $row['shooter_group'],
                    'scores' => [],
                ];
            }
            // Keep the most recent group if historical rows differ. New writes
            // synchronize the group across all of the user's league results.
            $players[$comp_id][$key]['group'] = (string) $row['shooter_group'];
            $players[$comp_id][$key]['scores'][(int) $row['round_index']] = [
                'score' => (float) $row['total_score'],
                'ten_x' => (int) ($row['total_x'] ?? 0),
                'marker' => $row['result_marker'] ?? '',
                'post_id' => (int) ($row['visible_post_id'] ?? 0),
            ];
        }
        $this->db->sql_freeresult($res);

        $standings = [];
        foreach ($players as $comp_id => $player_data)
        {
            $competition = $league['competitions'][$comp_id];
            $options = $competition['standings_options'] ?? standings_options::DEFAULTS;
            if (!$this->competition_has_tenx($competition))
            {
                $options['tenx_best']['tiebreak'] = false;
            }
            $standings[$comp_id] = $this->calculate_standings($player_data, (int) $league['best_rounds_count'], $options);
        }
        return $standings;
    }

    protected function calculate_standings(array $players_data, int $best_rounds_count, array $options): array
    {
        $standings = [];
        foreach ($players_data as $player)
        {
            // A start keeps its ordinary points and the independent 10X count.
            $rounds = $player['scores'];
            $starts = count($rounds);
            $numeric = array_values($rounds);
            usort($numeric, static function ($a, $b) {
                $cmp = $b['score'] <=> $a['score'];
                return $cmp ?: ($b['ten_x'] <=> $a['ten_x']);
            });
            // If scores tie at the best-N boundary, prefer the start with more 10X.
            $best = $best_rounds_count > 0 ? array_slice($numeric, 0, $best_rounds_count) : $numeric;
            $round_scores = [];
            $round_tenx = [];
            $round_markers = [];
            $round_post_ids = [];
            foreach ($rounds as $index => $entry)
            {
                $round_scores[$index] = $entry['score'];
                $round_tenx[$index] = $entry['ten_x'];
                $round_markers[$index] = $entry['marker'];
                $round_post_ids[$index] = $entry['post_id'];
            }
            // Scores are stored with two decimal places. Normalize sums
            // before ranking so 0.1 + 0.2 ties exactly with 0.3.
            $total_all = round(array_sum(array_column($numeric, 'score')), 2);
            $total_best = round(array_sum(array_column($best, 'score')), 2);
            $standings[] = [
                'user_id' => $player['user_id'],
                'username' => $player['username'],
                'user_colour' => $player['user_colour'],
                'group' => $player['group'],
                'round_scores' => $round_scores,
                'round_tenx' => $round_tenx,
                'round_markers' => $round_markers,
                'round_post_ids' => $round_post_ids,
                'total_best' => $total_best,
                'tenx_best' => array_sum(array_column($best, 'ten_x')),
                'total_all' => $total_all,
                'tenx_all' => array_sum(array_column($numeric, 'ten_x')),
                'starts' => $starts,
                'average' => $starts ? round($total_all / $starts, 8) : 0,
                'highest_single' => $starts ? $numeric[0]['score'] : 0,
                'rank' => 0,
            ];
        }

        $criteria = ['total_best'];
        foreach ($options as $key => $option)
        {
            if ($option['show'] && $option['tiebreak'])
            {
                $criteria[] = $key;
            }
        }
        $compare = static function (array $a, array $b) use ($criteria): int {
            foreach ($criteria as $key)
            {
                // Compare the average at the precision shown in the standings.
                $cmp = $key === 'average'
                    ? round($b[$key], 2) <=> round($a[$key], 2)
                    : $b[$key] <=> $a[$key];
                if ($cmp !== 0)
                {
                    return $cmp;
                }
            }
            return 0;
        };
        // Nickname ordering is only for display and does not break ranking ties.
        usort($standings, static function (array $a, array $b) use ($compare): int {
            return $compare($a, $b) ?: strnatcasecmp($a['username'], $b['username']);
        });

        $prev = null;
        $rank = 0;
        foreach ($standings as $pos => &$player)
        {
            if ($prev === null || $compare($prev, $player) !== 0)
            {
                $rank = $pos + 1;
            }
            $player['rank'] = $rank;
            $prev = $player;
        }
        unset($player);
        return $standings;
    }

}
