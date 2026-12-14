<?php

namespace tennano\osl\event;

use Symfony\Component\EventDispatcher\EventSubscriberInterface;
use tennano\osl\service\league_manager;
use tennano\osl\service\result_markers;
use tennano\osl\service\standings_options;

class main_listener implements EventSubscriberInterface
{
    protected $manager;
    protected $template;
    protected $request;
    protected $user;
    protected $auth;
    protected $language;
    protected $db;
    protected $leagues_table;
    protected $competitions_table;
    protected $results_table;
    protected $creator_permissions;
    protected $controller_helper;
    protected $phpbb_root_path;
    protected $php_ext;
    protected $pending_group_change = null;
    protected $correction_comment = '';
    protected $protected_result_post = null;
    protected $cached_leagues = [];
    protected $cached_rounds = [];
    protected $cached_standings = [];
    protected $cached_post_results = [];
    protected $corrections_table;
    protected $cached_post_corrections = [];

    public function __construct(
        \tennano\osl\service\league_manager $manager,
        \phpbb\template\template $template,
        \phpbb\request\request $request,
        \phpbb\user $user,
        \phpbb\auth\auth $auth,
        \phpbb\language\language $language,
        \phpbb\db\driver\driver_interface $db,
        string $leagues_table,
        string $competitions_table,
        string $results_table,
        \tennano\osl\service\creator_permissions $creator_permissions,
        \phpbb\controller\helper $controller_helper,
        string $corrections_table,
        string $phpbb_root_path,
        string $php_ext
    ) {
        $this->manager = $manager;
        $this->template = $template;
        $this->request = $request;
        $this->user = $user;
        $this->auth = $auth;
        $this->language = $language;
        $this->db = $db;
        $this->leagues_table = $leagues_table;
        $this->competitions_table = $competitions_table;
        $this->results_table = $results_table;
        $this->creator_permissions = $creator_permissions;
        $this->controller_helper = $controller_helper;
        $this->corrections_table = $corrections_table;
        $this->phpbb_root_path = $phpbb_root_path;
        $this->php_ext = $php_ext;
    }

    public static function getSubscribedEvents()
    {
        return [
            'core.user_setup' => 'load_language_on_setup',
            'core.viewforum_modify_page_title' => 'viewforum_add_creator_management_link',
            'core.posting_modify_template_vars' => 'posting_modify_template_vars',
            'core.posting_modify_post_data' => 'remember_result_post_content',
            'core.posting_modify_message_text' => 'prepare_group_change_post',
            'core.posting_modify_submit_post_before' => [
                ['submit_group_change_as_reply', 1],
                ['preserve_result_post_content', 0],
            ],
            'core.posting_modify_submission_errors' => 'posting_validate_submission',
            'core.submit_post_end' => 'submit_post_save_data',
            'core.delete_posts_after' => 'delete_posts_remove_results',
            'core.delete_topics_after_query' => 'delete_topics_remove_leagues',
            'core.viewtopic_get_post_data' => 'viewtopic_pin_league_rules',
            'core.viewtopic_modify_post_data' => 'viewtopic_preload_league_data',
            'core.viewtopic_modify_post_row' => 'viewtopic_modify_post_row',
            'core.parse_attachments_modify_template_data' => 'show_result_attachment_thumbnail',
            'core.viewtopic_modify_post_action_conditions' => 'allow_league_author_edit',
            'core.posting_modify_cannot_edit_conditions' => 'allow_league_author_posting_edit',
        ];
    }

    public function load_language_on_setup($event)
    {
        $langs = $event['lang_set_ext'];
        $langs[] = ['ext_name' => 'tennano/osl', 'lang_set' => 'common'];
        $event['lang_set_ext'] = $langs;
    }

    public function viewforum_add_creator_management_link($event)
    {
        $forum_id = (int) $event['forum_id'];
        if ((int) ($event['forum_data']['forum_type'] ?? 0) === FORUM_POST
            && $this->creator_permissions->can_manage($forum_id))
        {
            $this->template->assign_vars([
                'S_OSL_CAN_MANAGE_CREATORS' => true,
                'U_OSL_MANAGE_CREATORS' => $this->controller_helper->route('tennano_osl_manage_creators', ['forum_id' => $forum_id]),
            ]);
        }
    }

    /** The opt-in exception applies only to other users' existing league results. */
    protected function can_edit_league_result(array $post, array $league): bool
    {
        $user_id = (int) $this->user->data['user_id'];
        $forum_id = (int) ($post['forum_id'] ?? 0);
        $post_id = (int) ($post['post_id'] ?? 0);
        if ($user_id <= ANONYMOUS
            || empty($league['author_edit_results'])
            || $user_id !== (int) $league['league_author_id']
            || $user_id === (int) ($post['poster_id'] ?? 0)
            || $forum_id <= 0 || $post_id <= 0
            || !$this->auth->acl_get('f_read', $forum_id)
            || !$this->auth->acl_get('f_edit', $forum_id)
            || (int) ($post['post_visibility'] ?? 0) !== ITEM_APPROVED)
        {
            return false;
        }
        foreach ($this->result_by_post($post_id) as $result)
        {
            if ((int) $result['league_id'] === (int) $league['league_id'])
            {
                return true;
            }
        }
        return false;
    }

    public function allow_league_author_edit($event)
    {
        $row = $event['row'];
        $league = $this->get_cached_league((int) $row['topic_id']);
        if ($league && $this->can_edit_league_result($row, $league))
        {
            // Relax only the ownership check; phpBB's other restrictions remain.
            $event['s_cannot_edit'] = false;
        }
    }

    public function allow_league_author_posting_edit($event)
    {
        $row = $event['post_data'];
        $league = $this->get_cached_league((int) ($row['topic_id'] ?? 0));
        if ($league && $this->can_edit_league_result($row, $league))
        {
            $event['s_cannot_edit'] = false;
        }
    }

    public function remember_result_post_content($event)
    {
        $this->protected_result_post = null;
        if ($event['mode'] !== 'edit')
        {
            return;
        }
        $post = $event['post_data'];
        $league = $this->get_cached_league((int) $event['topic_id']);
        if ($league && $this->can_edit_league_result($post, $league))
        {
            // Capture the stored values before phpBB reads the editing form.
            $this->protected_result_post = $post;
        }
    }

    public function preserve_result_post_content($event)
    {
        $post = $this->protected_result_post;
        if (!$post || $event['mode'] !== 'edit' || (int) $event['post_id'] !== (int) $post['post_id'])
        {
            return;
        }
        $post_data = $event['post_data'];
        $post_data['post_subject'] = $post['post_subject'];
        $event['post_data'] = $post_data;
        // phpBB writes the checksum and formatting flags even for an unchanged message.
        $event['data'] = array_replace($event['data'], [
            'message' => $post['post_text'],
            'message_md5' => $post['post_checksum'],
            'bbcode_uid' => $post['bbcode_uid'],
            'bbcode_bitfield' => $post['bbcode_bitfield'],
            'enable_bbcode' => $post['enable_bbcode'],
            'enable_smilies' => $post['enable_smilies'],
            'enable_urls' => $post['enable_magic_url'],
            'enable_sig' => $post['enable_sig'],
        ]);
        $event['update_message'] = false;
        $event['update_subject'] = false;
    }

    protected function e($value): string
    {
        return utf8_htmlspecialchars((string) $value, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8');
    }

    /** Legacy leagues inherit visibility from text; edited leagues use the saved switch. */
    protected function reply_instructions_enabled(array $league): bool
    {
        $enabled = (int) ($league['reply_instructions_enabled'] ?? 2);
        return $enabled === 2
            ? trim((string) ($league['reply_instructions'] ?? '')) !== ''
            : $enabled === 1;
    }

    /** Validate acceptance of exactly the declaration displayed to the participant. */
    protected function declaration_accepted(array $league): bool
    {
        return $this->request->is_set_post('osl_declaration_accepted')
            && $this->request->variable('osl_declaration_accepted', 0, false, \phpbb\request\request_interface::POST) === 1
            && hash_equals(hash('sha256', (string) $league['declaration_text']),
                $this->request->variable('osl_declaration_hash', '', false, \phpbb\request\request_interface::POST));
    }

    protected function get_cached_league(int $topic_id): ?array
    {
        if (!array_key_exists($topic_id, $this->cached_leagues))
        {
            $this->cached_leagues[$topic_id] = $this->manager->get_league_by_topic($topic_id);
        }
        return $this->cached_leagues[$topic_id];
    }

    protected function get_first_post_id(int $topic_id, array $data): int
    {
        $first = (int) ($data['topic_first_post_id'] ?? 0);
        if ($first || !$topic_id)
        {
            return $first;
        }
        $res = $this->db->sql_query('SELECT topic_first_post_id FROM ' . TOPICS_TABLE . ' WHERE ' . $this->db->sql_in_set('topic_id', [$topic_id]));
        $row = $this->db->sql_fetchrow($res);
        $this->db->sql_freeresult($res);
        return (int) ($row['topic_first_post_id'] ?? 0);
    }

    /** Real system time for OSL submission windows. */
    protected function osl_now(): int
    {
        return time();
    }

    protected function format_date(int $timestamp): string
    {
        return (new \DateTimeImmutable('@' . $timestamp))->setTimezone(new \DateTimeZone('Europe/Warsaw'))->format('Y-m-d');
    }

    /** For late entries, accept shooting dates only in the last N days of the previous month. */
    protected function previous_round_earliest_date(array $round, int $extension_days): int
    {
        if ($extension_days <= 0)
        {
            return (int) $round['start_ts'];
        }
        $days = min(league_manager::MAX_EXTENSION_DAYS, $extension_days);
        $end_day = (new \DateTimeImmutable('@' . (int) $round['end_ts']))
            ->setTimezone(new \DateTimeZone('Europe/Warsaw'))->setTime(0, 0, 0);
        $earliest = $end_day->modify('-' . ($days - 1) . ' days')->getTimestamp();
        return max((int) $round['start_ts'], $earliest);
    }

    /** League configuration accepts a month and year, never a day. */
    protected function parse_start_month(string $month): int
    {
        if (!preg_match('/^[0-9]{4}-(0[1-9]|1[0-2])$/D', $month))
        {
            return 0;
        }
        $zone = new \DateTimeZone('Europe/Warsaw');
        $dt = \DateTimeImmutable::createFromFormat('!Y-m-d', $month . '-01', $zone);
        return ($dt && $dt->format('Y-m') === $month && $dt->getTimestamp() > 0)
            ? $dt->getTimestamp()
            : 0;
    }

    protected function format_start_month(int $timestamp): string
    {
        return (new \DateTimeImmutable('@' . $timestamp))->setTimezone(new \DateTimeZone('Europe/Warsaw'))->format('Y-m');
    }

    protected function parse_date(string $date, bool $at_noon = false): int
    {
        $zone = new \DateTimeZone('Europe/Warsaw');
        $dt = \DateTimeImmutable::createFromFormat('!Y-m-d', $date, $zone);
        if (!$dt || $dt->format('Y-m-d') !== $date)
        {
            return 0;
        }
        return $dt->setTime($at_noon ? 12 : 0, 0)->getTimestamp();
    }

    /**
     * Always derive the 10X limit from the maximum score (10 points per shot).
     * Series using 10X must have a positive maximum divisible by ten.
     */
    protected function tenx_shot_limit(array $field): int
    {
        $calculated = (float) ($field['max'] ?? 0) / 10.0;
        if (is_finite($calculated) && $calculated >= 1 && $calculated <= 10000 && abs($calculated - round($calculated)) < 0.0000001)
        {
            return (int) round($calculated);
        }

        return 0;
    }

    /** Only whole points or tenths are allowed, according to the series configuration. */
    protected function valid_score_precision(float $value, bool $decimal_enabled): bool
    {
        if (!is_finite($value))
        {
            return false;
        }
        $units = $decimal_enabled ? 10.0 : 1.0;
        return abs($value * $units - round($value * $units)) < 0.000001;
    }

    /** A discipline needs fractional totals when any of its series uses tenths. */
    protected function competition_has_decimal_scores(array $competition): bool
    {
        foreach ($competition['fields_schema'] as $field)
        {
            if (!empty($field['decimal_enabled']))
            {
                return true;
            }
        }
        return false;
    }

    /** Historical series may contain a now-unused, manually entered shot count. */
    protected function comparable_fields_schema(array $fields): array
    {
        foreach ($fields as &$field)
        {
            unset($field['shots']);
        }
        unset($field);
        return $fields;
    }

    /** Read editable discipline definitions, preserving stable IDs on first-post edits. */
    protected function posted_competitions(): array
    {
        $names = $this->request->variable('osl_comp_name', [''], true);
        $ids = $this->request->variable('osl_comp_id', [0]);
        $field_names = $this->request->variable('osl_comp_field_name', [['']], true);
        $field_mins = $this->request->variable('osl_comp_field_min', [[0.0]]);
        $field_maxs = $this->request->variable('osl_comp_field_max', [[0.0]]);
        $field_decimal = $this->request->variable('osl_comp_field_decimal', [[0]]);
        $field_tenx = $this->request->variable('osl_comp_field_tenx', [[0]]);
        $standings_defined = $this->request->variable('osl_comp_standings_defined', [0]);
        // phpBB infers array key types from the defaults: numeric slots, named columns.
        $standings_show = $this->request->variable('osl_comp_standings_show', [['' => 0]]);
        $standings_tiebreak = $this->request->variable('osl_comp_standings_tiebreak', [['' => 0]]);
        $output = [];
        foreach ($names as $slot => $name)
        {
            if (count($output) >= 20)
            {
                break;
            }
            $name = trim((string) $name);
            if ($name === '')
            {
                continue;
            }
            $fields = [];
            foreach (($field_names[$slot] ?? []) as $field_slot => $field_name)
            {
                if (count($fields) >= 20)
                {
                    break;
                }
                $field_name = trim((string) $field_name);
                if ($field_name !== '')
                {
                    $definition = [
                        'name' => $field_name,
                        'min' => (float) ($field_mins[$slot][$field_slot] ?? 0),
                        'max' => (float) ($field_maxs[$slot][$field_slot] ?? 0),
                    ];
                    // Preserve the JSON representation of existing whole-point series.
                    if (!empty($field_decimal[$slot][$field_slot]))
                    {
                        $definition['decimal_enabled'] = true;
                    }
                    if (!empty($field_tenx[$slot][$field_slot]))
                    {
                        $definition['ten_x_enabled'] = true;
                    }
                    $fields[] = $definition;
                }
            }
            $options = null;
            if (!empty($standings_defined[$slot]))
            {
                $options = [];
                foreach (array_keys(standings_options::DEFAULTS) as $key)
                {
                    $options[$key] = [
                        'show' => !empty($standings_show[$slot][$key]),
                        'tiebreak' => !empty($standings_tiebreak[$slot][$key]),
                    ];
                }
                $options = standings_options::normalize($options);
            }
            $output[] = [
                'id' => (int) ($ids[$slot] ?? 0),
                'name' => $name,
                'fields_schema' => $fields,
                'standings_options' => $options,
            ];
        }
        return $output;
    }

    protected function assign_standings_options(string $block, array $options, bool $has_tenx): void
    {
        $labels = [
            'tenx_best' => 'OSL_COL_TENX_SUM',
            'total_all' => 'OSL_STANDINGS_TOTAL_ALL',
            'average' => 'OSL_STANDINGS_AVERAGE',
            'starts' => 'OSL_COL_STARTS',
        ];
        foreach ($options as $key => $option)
        {
            $this->template->assign_block_vars($block, [
                'KEY' => $key,
                'NAME' => $this->language->lang($labels[$key]),
                'SHOW' => $option['show'],
                'TIEBREAK' => $option['tiebreak'],
                'HIDDEN' => $key === 'tenx_best' && !$has_tenx,
            ]);
        }
    }

    protected function submitted_competition_ids(): array
    {
        $raw = $this->request->variable('osl_selected', [0]);
        return array_values(array_unique(array_filter(array_map('intval', $raw), function ($id) { return $id > 0; })));
    }

    protected function result_by_post(int $post_id): array
    {
        $res = $this->db->sql_query('SELECT * FROM ' . $this->results_table . ' WHERE ' . $this->db->sql_in_set('post_id', [$post_id]));
        $results = [];
        while ($row = $this->db->sql_fetchrow($res))
        {
            $results[(int) $row['competition_id']] = $row;
        }
        $this->db->sql_freeresult($res);
        return $results;
    }

    /** Competitions already reported by this shooter in the currently active round. */
    protected function reported_competitions_for_round(int $league_id, int $user_id, int $round_index): array
    {
        if ($league_id <= 0 || $user_id <= 1 || $round_index <= 0)
        {
            return [];
        }

        $sql = 'SELECT competition_id FROM ' . $this->results_table . '
            WHERE ' . $this->db->sql_in_set('league_id', [$league_id]) . '
            AND ' . $this->db->sql_in_set('user_id', [$user_id]) . '
            AND ' . $this->db->sql_in_set('round_index', [$round_index]);
        $res = $this->db->sql_query($sql);
        $reported = [];
        while ($row = $this->db->sql_fetchrow($res))
        {
            $reported[(int) $row['competition_id']] = true;
        }
        $this->db->sql_freeresult($res);

        return $reported;
    }

    /** Current club/group is common to every competition in one league. */
    protected function get_shooter_group(int $league_id, int $user_id): string
    {
        if ($league_id <= 0 || $user_id <= 1)
        {
            return '';
        }
        $sql = 'SELECT shooter_group FROM ' . $this->results_table .
            ' WHERE ' . $this->db->sql_in_set('league_id', [$league_id]) .
            ' AND ' . $this->db->sql_in_set('user_id', [$user_id]) .
            ' ORDER BY result_id DESC';
        $res = $this->db->sql_query_limit($sql, 1);
        $row = $this->db->sql_fetchrow($res);
        $this->db->sql_freeresult($res);
        return $row ? (string) $row['shooter_group'] : '';
    }

    protected function league_has_results(int $league_id, int $competition_id = 0): bool
    {
        $where = ' WHERE ' . $this->db->sql_in_set('league_id', [$league_id]);
        if ($competition_id)
        {
            $where .= ' AND ' . $this->db->sql_in_set('competition_id', [$competition_id]);
        }
        $res = $this->db->sql_query_limit('SELECT result_id FROM ' . $this->results_table . $where, 1);
        $exists = (bool) $this->db->sql_fetchrow($res);
        $this->db->sql_freeresult($res);
        return $exists;
    }

    protected function marker_options(array $league, bool $include_empty = false): array
    {
        if (!$this->request->is_set_post('osl_marker_labels') && !$this->request->is_set_post('osl_marker_editor'))
        {
            return json_decode($league['marker_options'] ?? '', true) ?: [];
        }
        $colors = $this->request->variable('osl_marker_colors', ['']);
        $ids = $this->request->variable('osl_marker_ids', ['']);
        $known_ids = [];
        foreach (json_decode($league['marker_options'] ?? '', true) ?: [] as $option)
        {
            $known_ids[result_markers::option_id($option)] = true;
        }
        $options = [];
        foreach ($this->request->variable('osl_marker_labels', [''], true) as $index => $label)
        {
            $label = trim(html_entity_decode($label, ENT_QUOTES, 'UTF-8'));
            if ($include_empty || $label !== '')
            {
                $id = $ids[$index] ?? '';
                $options[] = ['label' => $label, 'color' => $colors[$index] ?? '',
                    'id' => isset($known_ids[$id]) ? $id : bin2hex(random_bytes(16))];
                unset($known_ids[$id]);
            }
        }
        return $options;
    }

    protected function same_marker_fields(array $league, array $options): bool
    {
        $stored = json_decode($league['marker_options'] ?? '', true) ?: [];
        $ids = static function (array $rows) {
            $ids = array_map([result_markers::class, 'option_id'], $rows);
            sort($ids, SORT_STRING);
            return $ids;
        };
        return $ids($stored) === $ids($options);
    }

    public function posting_modify_template_vars($event)
    {
        $mode = $event['mode'];
        $data = $event['post_data'];
        $topic_id = (int) ($event['topic_id'] ?? $data['topic_id'] ?? 0);
        $post_id = (int) ($event['post_id'] ?? $data['post_id'] ?? 0);
        $forum_id = (int) ($event['forum_id'] ?? $data['forum_id'] ?? 0);
        $first_id = $this->get_first_post_id($topic_id, $data);
        $league = $topic_id ? $this->get_cached_league($topic_id) : null;
        $is_edit_first = $mode === 'edit' && $post_id > 0 && $post_id === $first_id;
        if (($mode === 'post' || $is_edit_first) && $this->creator_permissions->can_create($forum_id))
        {
            $start = $this->request->variable('osl_start_date', $league
                ? $this->format_start_month((int) $league['start_date'])
                : $this->format_start_month($this->osl_now()));
            $this->template->assign_vars([
                'S_OSL_CAN_CREATE_LEAGUE' => true,
                'OSL_LEAGUE_LOCKED' => (bool) $league,
                'OSL_ENABLED' => (bool) $league || $this->request->is_set_post('osl_enabled'),
                // phpBB already prepares this subject for safe template output.
                // The live preview is updated from the native #subject field.
                'OSL_TITLE' => (string) ($data['post_subject'] ?? ''),
                'OSL_HAS_TOPIC_SUBJECT' => trim((string) ($data['post_subject'] ?? '')) !== '',
                'OSL_SHORT_NAME' => $this->e($this->request->variable('osl_short_name', $league['short_name'] ?? '', true)),
                'OSL_START_DATE' => $this->e($league ? $this->format_start_month((int) $league['start_date']) : $start),
                'OSL_DURATION_MONTHS' => $league ? (int) $league['duration_months'] : $this->request->variable('osl_duration_months', 12),
                'OSL_BEST_ROUNDS' => $this->request->variable('osl_best_rounds', (int) ($league['best_rounds_count'] ?? 8)),
                'OSL_MAX_EXTENSION_DAYS' => league_manager::MAX_EXTENSION_DAYS,
                'OSL_EXTENSION_DAYS' => $this->request->variable('osl_extension_days', (int) ($league['extension_days'] ?? 0)),
                'OSL_GROUPS_ENABLED' => !$league && $this->request->is_set_post('osl_form_league')
                    ? $this->request->is_set_post('osl_groups_enabled')
                    : (bool) ($league['groups_enabled'] ?? false),
                'OSL_INSTRUCTIONS_ENABLED' => $this->request->is_set_post('osl_form_league')
                    ? $this->request->is_set_post('osl_instructions_enabled')
                    : ($league ? $this->reply_instructions_enabled($league) : false),
                'OSL_DECLARATION_ENABLED' => $this->request->is_set_post('osl_form_league')
                    ? $this->request->is_set_post('osl_declaration_enabled')
                    : !empty($league['declaration_enabled']),
                'OSL_DECLARATION_CONFIG_TEXT' => $this->e($this->request->is_set_post('osl_form_league')
                    ? $this->request->untrimmed_variable('osl_declaration_text', '', true)
                    : (string) ($league['declaration_text'] ?? '')),
                'OSL_AUTHOR_EDIT_RESULTS' => $this->request->is_set_post('osl_form_league')
                    ? $this->request->is_set_post('osl_author_edit_results')
                    : !empty($league['author_edit_results']),
                'OSL_INSTRUCTIONS_TEXT' => $this->e($this->request->is_set_post('osl_form_league')
                    ? $this->request->untrimmed_variable('osl_reply_instructions', '', true)
                    : ($league['reply_instructions'] ?? '')),
            ]);
            $definitions = [];
            $marker_rows = $this->marker_options($league ?? [], true);
            if ($league && !$this->same_marker_fields($league, $marker_rows))
            {
                $marker_rows = json_decode($league['marker_options'] ?? '', true) ?: [];
            }
            $prototype_index = count($marker_rows);
            $this->template->assign_var('S_OSL_SHOW_MARKER_EDITOR', !$league || !empty($marker_rows));
            $marker_rows[] = ['label' => '', 'color' => ''];
            foreach ($marker_rows as $index => $option)
            {
                $this->template->assign_block_vars('osl_marker_rows', [
                    'INDEX' => $index, 'LABEL' => $this->e($option['label']), 'PROTOTYPE' => $index === $prototype_index,
                    'OPTION_ID' => $index === $prototype_index ? '' : result_markers::option_id($option),
                ]);
                foreach (result_markers::PALETTE as $color => $pair)
                {
                    $this->template->assign_block_vars('osl_marker_rows.colors', [
                        'KEY' => $color, 'BG' => $pair[0], 'FG' => $pair[1],
                        'NAME' => $this->language->lang('OSL_COLOR_' . strtoupper($color)),
                        'CHECKED' => $color === $option['color'],
                    ]);
                }
            }
            if ($this->request->is_set_post('osl_comp_name'))
            {
                $definitions = $this->posted_competitions();
            }
            // Always render saved scoring definitions from the database.
            if ($league)
            {
                $posted = $definitions;
                $definitions = [];
                foreach ($league['competitions'] as $id => $stored)
                {
                    $name = $stored['title'];
                    $options = $stored['standings_options'];
                    foreach ($posted as $candidate)
                    {
                        if ((int) $candidate['id'] === (int) $id)
                        {
                            $name = $candidate['name'];
                            $options = $candidate['standings_options'] ?? $options;
                            break;
                        }
                    }
                    $definitions[] = [
                        'id' => $id,
                        'name' => $name,
                        'fields_schema' => $stored['fields_schema'],
                        'standings_options' => $options,
                    ];
                }
                foreach ($posted as $candidate)
                {
                    if (!$candidate['id'])
                    {
                        $definitions[] = $candidate;
                    }
                }
            }
            if (!$definitions)
            {
                $definitions = [['id' => 0, 'name' => $this->language->lang('OSL_DEFAULT_COMPETITION_NAME'), 'fields_schema' => [['name' => $this->language->lang('OSL_DEFAULT_FIELD_NAME'), 'min' => 0, 'max' => 40]]]];
            }
            $this->assign_standings_options('osl_standings_defaults', standings_options::DEFAULTS, false);
            foreach ($definitions as $slot => $comp)
            {
                $this->template->assign_block_vars('osl_competitions', [
                    'INDEX' => $slot,
                    'ID' => $comp['id'],
                    'NAME' => $this->e($comp['name']),
                    'LOCKED' => (bool) $comp['id'],
                ]);
                $this->assign_standings_options(
                    'osl_competitions.standings',
                    $comp['standings_options'] ?? standings_options::DEFAULTS,
                    $this->manager->competition_has_tenx($comp)
                );
                foreach ($comp['fields_schema'] as $i => $field)
                {
                    $this->template->assign_block_vars('osl_competitions.fields', [
                        'INDEX' => $i,
                        'NAME' => $this->e($field['name']),
                        'MIN' => $field['min'],
                        'MAX' => $field['max'],
                        'DECIMAL_ENABLED' => !empty($field['decimal_enabled']),
                        'TENX_ENABLED' => !empty($field['ten_x_enabled']),
                    ]);
                }
            }
        }

        $is_result_post = $mode === 'reply' || $mode === 'quote' || ($mode === 'edit' && $post_id !== $first_id);
        if (!$is_result_post || !$league)
        {
            return;
        }
        $can_move_result = $mode === 'edit' && $this->can_edit_league_result(
            array_replace($data, ['forum_id' => $forum_id, 'post_id' => $post_id]), $league
        );
        $can_edit_others = $this->auth->acl_get('m_edit', $forum_id)
            || $this->auth->acl_get('a_')
            || $can_move_result;
        $is_own = $mode !== 'edit' || (int) ($data['poster_id'] ?? 0) === (int) $this->user->data['user_id'];
        if (!$can_edit_others && !$is_own)
        {
            return;
        }

        // A placeholder belongs to the editor UI only: it is never put in
        // phpBB's message field or included in the submitted post contents.
        if ($mode === 'reply' && $this->reply_instructions_enabled($league)
            && trim((string) ($league['reply_instructions'] ?? '')) !== '')
        {
            $this->template->assign_vars([
                'S_OSL_REPLY_INSTRUCTIONS' => true,
                'OSL_REPLY_INSTRUCTIONS' => $this->e($league['reply_instructions']),
            ]);
        }

        $existing = $mode === 'edit' ? $this->result_by_post($post_id) : [];
        $is_submitted = $this->request->is_set_post('osl_form_results');
        $selected = $is_submitted ? $this->submitted_competition_ids() : array_keys($existing);
        $posted_dates = $this->request->variable('osl_date', ['']);
        $posted_scores = $this->request->variable('osl_score', [['']]);
        $posted_markers = $this->request->variable('osl_marker', ['']);
        $posted_tenx = $this->request->variable('osl_tenx', [['']]);
        $shooter_id = $mode === 'edit' ? (int) ($data['poster_id'] ?? 0) : (int) $this->user->data['user_id'];

        // Current and previous-round availability is computed on the server,
        // using full calendar-month boundaries in Europe/Warsaw.
        $now = $this->osl_now();
        $today = $this->format_date($now);
        $windows = $this->manager->get_submission_periods($league, $now);
        $current_round = (int) $windows['current'];
        $previous_round = (int) $windows['previous'];
        $current_reported = $this->reported_competitions_for_round(
            (int) $league['league_id'], $shooter_id, $current_round
        );
        $previous_reported = $this->reported_competitions_for_round(
            (int) $league['league_id'], $shooter_id, $previous_round
        );
        $posted_previous = $this->request->variable('osl_previous_period', [0]);

        $group = !$league['groups_enabled'] ? '' : ($is_submitted
            ? $this->request->variable('osl_shooter_group', '', true)
            : $this->get_shooter_group((int) $league['league_id'], $shooter_id));
        $own_result = $shooter_id === (int) $this->user->data['user_id'];
        $require_declaration = $own_result && !empty($league['declaration_enabled']);
        $this->template->assign_vars([
            'S_OSL_REQUIRE_DECLARATION' => $require_declaration,
            'S_OSL_DECLARATION_ACCEPTED' => $require_declaration && $is_submitted && $this->declaration_accepted($league),
            'OSL_DECLARATION_TEXT' => $this->e((string) ($league['declaration_text'] ?? '')),
            'OSL_DECLARATION_HASH' => hash('sha256', (string) ($league['declaration_text'] ?? '')),
            'S_OSL_CAN_SUBMIT_RESULT' => true,
            'S_OSL_CORRECTION_COMMENT' => $can_move_result,
            'OSL_COMMENT_VALUE' => $can_move_result ? $this->request->variable('osl_correction_comment', '', true) : '',
            'S_OSL_HAS_GROUPS' => (bool) $league['groups_enabled'],
            'OSL_SHOOTER_GROUP' => $this->e($group),
        ]);

        // phpBB reads SHOW_PANEL from page_data after this event.
        // Default to the results tab for a new reply, but preserve any
        // explicitly selected tab when the form is submitted again.
        if ($can_move_result || ($mode === 'reply' && $this->request->variable('show_panel', '') === ''))
        {
            $page_data = $event['page_data'];
            $page_data['SHOW_PANEL'] = 'osl-result-panel';
            $event['page_data'] = $page_data;
        }

        $short_league_name = trim((string) ($league['short_name'] ?? ''));
        $league_start = (int) ($windows['rounds'][1]['start_ts'] ?? 0);
        if ($league_start > $now)
        {
            $start_date = $this->format_date($league_start);
            if ($this->language->get_used_language() === 'pl')
            {
                [$year, $month, $day] = explode('-', $start_date);
                $month_name = $this->language->lang(['OSL_RESULT_START_MONTHS', (int) $month]);
                $start_date = (int) $day . ' ' . $month_name . ' ' . $year;
            }

            $this->template->assign_var('OSL_RESULT_LEAGUE_START_NOTICE', $this->e($this->language->lang(
                'OSL_RESULT_LEAGUE_START_NOTICE',
                $short_league_name !== '' ? $short_league_name : $league['title'],
                $start_date
            )));
        }

        // Prefix discipline headings only in the result-entry form.
        // Competition names in storage, standings and exports stay unchanged.
        foreach ($league['competitions'] as $comp_id => $competition)
        {
            $saved = $existing[$comp_id] ?? null;
            $scores = $saved ? (json_decode($saved['scores_data'], true) ?: []) : [];
            $tenx_scores = $saved ? (json_decode($saved['x_scores_data'] ?? '', true) ?: []) : [];
            $editing_existing = $mode === 'edit' && $saved !== null;
            // Other users' results can be corrected, but never added on their behalf.
            $can_current = $own_result && $current_round > 0 && empty($current_reported[$comp_id]);
            $can_previous = $own_result && $previous_round > 0 && empty($previous_reported[$comp_id]);
            $show_previous = !$editing_existing && $previous_round > 0;
            $use_previous = $show_previous && ($is_submitted
                ? !empty($posted_previous[$comp_id])
                : (!$can_current && $can_previous));
            $may_submit = $editing_existing || $can_current || $can_previous;
            $chosen_round = $editing_existing ? (int) $saved['round_index']
                : ($use_previous ? $previous_round : $current_round);
            $chosen_bounds = $windows['rounds'][$chosen_round] ?? null;
            $default_date = $use_previous && $chosen_bounds
                ? $this->format_date((int) $chosen_bounds['end_ts'])
                : $today;
            $date = $is_submitted ? ($posted_dates[$comp_id] ?? $default_date)
                : ($saved ? $this->format_date((int) $saved['round_date']) : $default_date);
            $current_bounds = $editing_existing ? $chosen_bounds : ($windows['rounds'][$current_round] ?? null);
            if ($editing_existing && $can_move_result && $windows['rounds'])
            {
                $current_bounds = [
                    'start_ts' => $windows['rounds'][1]['start_ts'],
                    'end_ts' => $windows['rounds'][count($windows['rounds'])]['end_ts'],
                ];
            }
            $current_date_min = $current_bounds ? $this->format_date((int) $current_bounds['start_ts']) : '';
            $current_date_max = $current_bounds ? $this->format_date(min((int) $current_bounds['end_ts'], $now)) : '';
            $previous_bounds = $windows['rounds'][$previous_round] ?? null;
            $previous_date_min = $previous_bounds
                ? $this->format_date($this->previous_round_earliest_date($previous_bounds, (int) ($league['extension_days'] ?? 0)))
                : '';
            $saved_marker = $saved['result_marker'] ?? '';
            $marker_choices = result_markers::choices($league, $saved_marker);
            $current_marker = json_decode(result_markers::current($league, $saved_marker), true);
            $selected_marker = $current_marker ? result_markers::option_id($current_marker) : '';
            if ($is_submitted && isset($posted_markers[$comp_id]))
            {
                $selected_marker = $posted_markers[$comp_id];
            }
            $this->template->assign_block_vars('osl_result_competitions', [
                'HAS_MARKERS' => (bool) $marker_choices,
                'ID' => $comp_id,
                'NAME' => $this->e(($short_league_name !== '' ? $short_league_name . ' ' : '') . $competition['title']),
                'REPORTED_THIS_MONTH' => !$may_submit,
                'NO_OPEN_PERIOD' => $current_round === 0 && $previous_round === 0,
                'SELECTED' => $may_submit && in_array($comp_id, $selected, true),
                'SHOW_PREVIOUS_PERIOD' => $show_previous,
                'PREVIOUS_SELECTED' => $use_previous,
                'PREVIOUS_REPORTED' => !$can_previous,
                'CURRENT_ALLOWED' => $editing_existing || $can_current,
                'PREVIOUS_ALLOWED' => $can_previous,
                'CURRENT_START' => $current_date_min,
                'CURRENT_END' => $current_date_max,
                'TODAY' => $today,
                'PREVIOUS_START' => $previous_date_min,
                'PREVIOUS_END' => $previous_bounds ? $this->format_date(min((int) $previous_bounds['end_ts'], $now)) : '',
                'DATE_MIN' => $use_previous ? $previous_date_min : $current_date_min,
                'DATE_MAX' => $use_previous && $previous_bounds
                    ? $this->format_date(min((int) $previous_bounds['end_ts'], $now))
                    : ($current_date_max ?: $today),
                'DATE' => $this->e($date),
            ]);
            foreach ($marker_choices as $key => $snapshot)
            {
                $this->template->assign_block_vars('osl_result_competitions.markers', [
                    'KEY' => $key, 'SELECTED' => $selected_marker === $key,
                ] + result_markers::display($snapshot));
            }
            foreach ($competition['fields_schema'] as $index => $field)
            {
                $val = $is_submitted ? ($posted_scores[$comp_id][$index] ?? '') : ($scores[$index] ?? '');
                $tenx_enabled = !empty($field['ten_x_enabled']);
                $tenx_value = $is_submitted
                    ? ($posted_tenx[$comp_id][$index] ?? '0')
                    : ($tenx_scores[$index] ?? 0);
                $this->template->assign_block_vars('osl_result_competitions.fields', [
                    'INDEX' => $index,
                    'NAME' => $this->e($field['name']),
                    'MIN' => $field['min'],
                    'MAX' => $field['max'],
                    'VALUE' => $this->e($val),
                    'DECIMAL_ENABLED' => !empty($field['decimal_enabled']),
                    'TENX_ENABLED' => $tenx_enabled,
                    'TENX_MAX' => $this->tenx_shot_limit($field),
                    'TENX_VALUE' => $this->e($tenx_value),
                ]);
            }
        }
    }

    /** Read a whole number without silently coercing fractions or text to integers. */
    protected function posted_league_integer(string $name): int
    {
        $value = $this->request->variable($name, '', false, \phpbb\request\request_interface::POST);
        return preg_match('/\A[0-9]+\z/', $value) ? (int) $value : -1;
    }

    public function prepare_group_change_post($event)
    {
        $this->pending_group_change = null;
        if (!$event['submit'] || !in_array($event['mode'], ['reply', 'edit'], true)
            || !$this->request->is_set_post('osl_form_results')
            || !$this->request->is_set_post('osl_shooter_group')
            || trim($this->request->variable('message', '', true)) !== ''
            || !$this->user->data['is_registered'])
        {
            return;
        }
        $topic_id = (int) $event['topic_id'];
        $forum_id = (int) $event['forum_id'];
        $league = $this->get_cached_league($topic_id);
        if (!$league || empty($league['groups_enabled'])
            || !$this->auth->acl_get('f_reply', $forum_id)
            || !$this->auth->acl_get('f_read', $forum_id))
        {
            return;
        }
        $actor_id = (int) $this->user->data['user_id'];
        $editing = $event['mode'] === 'edit';
        $post = $event['post_data'];
        $user_id = $editing ? (int) ($post['poster_id'] ?? 0) : $actor_id;
        $selected = $this->submitted_competition_ids();
        if ($editing)
        {
            $old = $this->result_by_post((int) $event['post_id']);
            if (!$old || ($user_id !== $actor_id
                && !$this->auth->acl_get('m_edit', $forum_id)
                && !$this->auth->acl_get('a_')
                && !$this->can_edit_league_result($post, $league)))
            {
                return;
            }
            foreach ($old as $row)
            {
                if ((int) $row['league_id'] !== (int) $league['league_id']
                    || (int) $row['user_id'] !== $user_id)
                {
                    return;
                }
            }
            // Disabled declaration fields are absent; never interpret that as deletion.
            if ($selected || $user_id !== $actor_id || empty($league['declaration_enabled'])
                || $this->declaration_accepted($league))
            {
                if (array_diff($selected, array_keys($old)) || array_diff(array_keys($old), $selected))
                {
                    return;
                }
                $dates = $this->request->variable('osl_date', ['']);
                $markers = $this->request->variable('osl_marker', ['']);
                $scores = $this->request->variable('osl_score', [['']]);
                $tenx = $this->request->variable('osl_tenx', [['']]);
                foreach ($old as $id => $row)
                {
                    $saved_marker = $row['result_marker'] ?? '';
                    if (result_markers::submitted($league, $markers, $id, $saved_marker) !== $saved_marker
                        || $this->parse_date((string) ($dates[$id] ?? ''), true) !== (int) $row['round_date'])
                    {
                        return;
                    }
                    foreach ($league['competitions'][$id]['fields_schema'] as $index => $field)
                    {
                        $value = str_replace(',', '.', trim((string) ($scores[$id][$index] ?? '')));
                        $saved = json_decode($row['scores_data'], true);
                        $saved_x = json_decode($row['x_scores_data'], true);
                        if (!is_numeric($value) || (float) $value !== (float) ($saved[$index] ?? NAN)
                            || (!empty($field['ten_x_enabled']) && (!ctype_digit((string) ($tenx[$id][$index] ?? '0'))
                                || (int) ($tenx[$id][$index] ?? 0) !== (int) ($saved_x[$index] ?? 0))))
                        {
                            return;
                        }
                    }
                }
            }
        }
        elseif ($selected)
        {
            return;
        }
        $league_id = (int) $league['league_id'];
        $group = trim($this->request->variable('osl_shooter_group', '', true));
        $res = $this->db->sql_query_limit('SELECT shooter_group FROM ' . $this->results_table .
            ' WHERE ' . $this->db->sql_in_set('league_id', [$league_id]) . ' AND ' . $this->db->sql_in_set('user_id', [$user_id]) .
            ' ORDER BY result_id DESC', 1);
        $row = $this->db->sql_fetchrow($res);
        $this->db->sql_freeresult($res);
        if (!$row || $group === (string) $row['shooter_group'])
        {
            return;
        }
        if (utf8_strlen(html_entity_decode($group, ENT_QUOTES, 'UTF-8')) > 20)
        {
            $errors = $event['error'];
            $errors[] = $this->language->lang('OSL_ERR_GROUP_LENGTH');
            $event['error'] = $errors;
            return;
        }
        // Escape bracket characters so names cannot introduce BBCode markup.
        $plain = static function ($value) {
            return str_replace(['[', ']'], ['&#91;', '&#93;'], (string) $value);
        };
        $name = $plain($this->user->data['username']);
        $old_group = $plain($row['shooter_group']);
        $new_group = $plain($group);
        if ($user_id !== $actor_id)
        {
            $sql = 'SELECT username FROM ' . USERS_TABLE . ' WHERE ' . $this->db->sql_in_set('user_id', [$user_id]);
            $res = $this->db->sql_query($sql);
            $target = $this->db->sql_fetchfield('username');
            $this->db->sql_freeresult($res);
            $target = $plain($target);
            $message = $old_group === ''
                ? $this->language->lang('OSL_GROUP_OTHER_ADDED', $name, $target, $new_group)
                : ($new_group === ''
                    ? $this->language->lang('OSL_GROUP_OTHER_REMOVED', $name, $target, $old_group)
                    : $this->language->lang('OSL_GROUP_OTHER_CHANGED', $name, $target, $old_group, $new_group));
        }
        elseif ($old_group === '')
        {
            $message = $this->language->lang('OSL_GROUP_POST_ADDED', $name, $new_group);
        }
        elseif ($new_group === '')
        {
            $message = $this->language->lang('OSL_GROUP_POST_REMOVED', $name, $old_group);
        }
        else
        {
            $message = $this->language->lang('OSL_GROUP_POST_CHANGED', $name, $old_group, $new_group);
        }
        $date = new \DateTimeImmutable('@' . $this->osl_now());
        $date = $date->setTimezone(new \DateTimeZone('Europe/Warsaw'));
        $parser = $event['message_parser'];
        if (!empty($parser->attachment_data))
        {
            return;
        }
        $parser->message = $message . "\n" . $this->language->lang('OSL_GROUP_POST_DATE', $date->format('d.m.Y'), $date->format('H:i'));
        if ($editing && $this->can_edit_league_result($post, $league))
        {
            $comment = trim($this->request->variable('osl_correction_comment', '', true));
            if ($comment !== '')
            {
                $parser->message .= "\n\n" . $this->language->lang('OSL_CORRECTION_NOTE_FROM', $name) . "\n" . $plain($comment);
            }
        }
        $this->pending_group_change = ['league_id' => $league_id, 'user_id' => $user_id, 'group' => $group, 'editing' => $editing];
    }

    // Let phpBB publish the notice as a new reply, never overwrite the original result post.
    public function submit_group_change_as_reply($event)
    {
        if ($event['mode'] !== 'edit' || empty($this->pending_group_change['editing']))
        {
            return;
        }
        $data = $event['data'];
        $data['post_id'] = 0;
        $data['poster_id'] = (int) $this->user->data['user_id'];
        $data['poster_ip'] = $this->user->ip;
        $data['post_edit_user'] = 0;
        $data['post_edit_reason'] = '';
        $data['post_edit_locked'] = 0;
        $data['post_visibility'] = false;
        $data['post_checksum'] = '';
        $data['attachment_data'] = [];
        $data['filename_data'] = [];
        $data['notify'] = false;
        $data['notify_set'] = 0;
        $event['data'] = $data;
        $event['mode'] = 'reply';
        $event['post_id'] = 0;
        $event['post_author_name'] = '';
        $event['poll'] = [];
        $event['update_message'] = true;
        $event['update_subject'] = true;
    }

    public function posting_validate_submission($event)
    {
        if (!$event['submit'])
        {
            return;
        }
        $errors = $event['error'];
        if ($this->pending_group_change !== null)
        {
            // Only a verified group-only change is exempt from result validation.
            $empty_message_error = $this->language->lang('TOO_FEW_CHARS');
            $event['error'] = array_values(array_filter($errors, static function ($error) use ($empty_message_error) {
                return $error !== $empty_message_error;
            }));
            return;
        }
        $mode = $event['mode'];
        $data = $event['post_data'];
        $topic_id = (int) ($event['topic_id'] ?? $data['topic_id'] ?? 0);
        $post_id = (int) ($event['post_id'] ?? $data['post_id'] ?? 0);
        $forum_id = (int) ($event['forum_id'] ?? $data['forum_id'] ?? 0);
        $first_id = $this->get_first_post_id($topic_id, $data);
        $league = $topic_id ? $this->get_cached_league($topic_id) : null;

        if (($mode === 'post' || ($mode === 'edit' && $post_id === $first_id)) && $this->request->is_set_post('osl_form_league'))
        {
            if ($league && !$this->request->is_set_post('osl_enabled'))
            {
                $errors[] = $this->language->lang('OSL_ERR_DISABLE');
            }
            if ($this->request->is_set_post('osl_enabled'))
            {
                if (!$this->creator_permissions->can_create($forum_id))
                {
                    $errors[] = $this->language->lang('OSL_ERR_PERMISSION');
                }
                $title = trim((string) ($data['post_subject'] ?? ''));
                if ($title === '')
                {
                    $errors[] = $this->language->lang('OSL_ERR_NO_TITLE');
                }
                $start = $this->parse_start_month($this->request->variable('osl_start_date', ''));
                if (!$start)
                {
                    $errors[] = $this->language->lang('OSL_ERR_DATE_INVALID');
                }
                $duration = $this->posted_league_integer('osl_duration_months');
                $best = $this->posted_league_integer('osl_best_rounds');
                $extension_days = $this->posted_league_integer('osl_extension_days');
                $used_colors = [];
                $marker_options = $this->marker_options($league ?? []);
                if ($league && !$this->same_marker_fields($league, $marker_options))
                {
                    $errors[] = $this->language->lang('OSL_ERR_MARKERS_LOCKED');
                }
                foreach ($marker_options as $option)
                {
                    if (!isset(result_markers::PALETTE[$option['color']]) || utf8_strlen($option['label']) > 80)
                    {
                        $errors[] = $this->language->lang('OSL_ERR_MARKER');
                        break;
                    }
                    if (isset($used_colors[$option['color']]))
                    {
                        $errors[] = $this->language->lang('OSL_ERR_MARKER_COLOR_USED');
                        break;
                    }
                    $used_colors[$option['color']] = true;
                }
                if ($extension_days < 0 || $extension_days > league_manager::MAX_EXTENSION_DAYS)
                {
                    $errors[] = $this->language->lang('OSL_ERR_EXTENSION_DAYS', league_manager::MAX_EXTENSION_DAYS);
                }
                if ($duration < 1 || $duration > 24 || $best < 1 || $best > $duration)
                {
                    $errors[] = $this->language->lang('OSL_ERR_LIMITS');
                }
                $short_name = $this->request->untrimmed_variable('osl_short_name', '', true);
                if (utf8_strlen(html_entity_decode($short_name, ENT_QUOTES, 'UTF-8')) > 20)
                {
                    $errors[] = $this->language->lang('OSL_ERR_SHORT_NAME_LENGTH');
                }
                if (utf8_strlen($this->request->untrimmed_variable('osl_reply_instructions', '', true)) > 10000)
                {
                    $errors[] = $this->language->lang('OSL_ERR_REPLY_INSTRUCTIONS_LENGTH');
                }
                $declaration = $this->request->untrimmed_variable('osl_declaration_text', '', true);
                if ($this->request->is_set_post('osl_declaration_enabled') && trim($declaration) === '')
                {
                    $errors[] = $this->language->lang('OSL_ERR_DECLARATION_EMPTY');
                }
                if (utf8_strlen(html_entity_decode($declaration, ENT_QUOTES, 'UTF-8')) > 10000)
                {
                    $errors[] = $this->language->lang('OSL_ERR_DECLARATION_LENGTH');
                }
                $definitions = $this->posted_competitions();
                if (!$definitions)
                {
                    $errors[] = $this->language->lang('OSL_ERR_NO_COMPETITIONS');
                }
                $seen_names = [];
                $seen_ids = [];
                $retained = [];
                foreach ($definitions as $comp)
                {
                    if (utf8_strlen(html_entity_decode($comp['name'], ENT_QUOTES, 'UTF-8')) > 80)
                    {
                        $errors[] = $this->language->lang('OSL_ERR_COMPETITION_NAME_LENGTH');
                    }
                    $name_key = strtolower($comp['name']);
                    if (isset($seen_names[$name_key]))
                    {
                        $errors[] = $this->language->lang('OSL_ERR_DUPLICATE_COMPETITION');
                    }
                    $seen_names[$name_key] = true;
                    if (!$comp['fields_schema'])
                    {
                        $errors[] = $this->language->lang('OSL_ERR_NO_FIELDS');
                    }
                    foreach ($comp['fields_schema'] as $field)
                    {
                        if (utf8_strlen(html_entity_decode($field['name'], ENT_QUOTES, 'UTF-8')) > 80)
                        {
                            $errors[] = $this->language->lang('OSL_ERR_FIELD_NAME_LENGTH');
                        }
                        if ($field['min'] > $field['max'])
                        {
                            $errors[] = $this->language->lang('OSL_ERR_INVALID_RANGE');
                        }
                        $decimal_enabled = !empty($field['decimal_enabled']);
                        if (!$this->valid_score_precision((float) $field['min'], $decimal_enabled)
                            || !$this->valid_score_precision((float) $field['max'], $decimal_enabled))
                        {
                            $errors[] = $this->language->lang('OSL_ERR_FIELD_PRECISION', $this->e($field['name']));
                        }
                        if (!empty($field['ten_x_enabled']) && $this->tenx_shot_limit($field) < 1)
                        {
                            $errors[] = $this->language->lang('OSL_ERR_TENX_SHOTS', $this->e($field['name']));
                        }
                    }
                    if ($comp['id'])
                    {
                        if (!$league || !isset($league['competitions'][$comp['id']]) || isset($seen_ids[$comp['id']]))
                        {
                            $errors[] = $this->language->lang('OSL_ERR_INVALID_COMPETITION');
                        }
                        else
                        {
                            $current = $league['competitions'][$comp['id']];
                            if ($this->comparable_fields_schema($current['fields_schema']) != $this->comparable_fields_schema($comp['fields_schema']))
                            {
                                $errors[] = $this->language->lang('OSL_ERR_COMPETITION_LOCKED');
                            }
                        }
                        $seen_ids[$comp['id']] = true;
                        $retained[$comp['id']] = true;
                    }
                }
                if ($league)
                {
                    {
                        if ($this->format_start_month($start) !== $this->format_start_month((int) $league['start_date'])
                            || $duration !== (int) $league['duration_months'])
                        {
                            $errors[] = $this->language->lang('OSL_ERR_SCHEDULE_LOCKED');
                        }
                        $groups_enabled = $this->request->is_set_post('osl_groups_enabled');
                        if ($groups_enabled !== (bool) $league['groups_enabled'])
                        {
                            $errors[] = $this->language->lang('OSL_ERR_GROUPS_LOCKED');
                        }
                    }
                    foreach ($league['competitions'] as $id => $comp)
                    {
                        if (!isset($retained[$id]))
                        {
                            $errors[] = $this->language->lang('OSL_ERR_COMPETITION_LOCKED');
                        }
                    }
                }
            }
        }

        if ($league && $mode !== 'post' && $post_id !== $first_id && $this->request->is_set_post('osl_form_results'))
        {
            $selected = $this->submitted_competition_ids();
            $dates = $this->request->variable('osl_date', ['']);
            $scores = $this->request->variable('osl_score', [['']]);
            $tenx = $this->request->variable('osl_tenx', [['']]);
            $previous_choices = $this->request->variable('osl_previous_period', [0]);
            $now = $this->osl_now();
            $today = $this->format_date($now);
            $windows = $this->manager->get_submission_periods($league, $now);
            $saved_in_this_post = $mode === 'edit' ? $this->result_by_post($post_id) : [];
            $markers = $this->request->variable('osl_marker', ['']);
            $can_move_result = $saved_in_this_post && $this->can_edit_league_result(
                array_replace($data, ['forum_id' => $forum_id, 'post_id' => $post_id]), $league
            );
            $this->correction_comment = $can_move_result
                ? trim($this->request->variable('osl_correction_comment', '', true)) : '';
            $shooter_id = $mode === 'edit' ? (int) ($data['poster_id'] ?? 0) : (int) $this->user->data['user_id'];
            $own_result = $shooter_id === (int) $this->user->data['user_id'];
            // Existing selections can be absent when the declaration fieldset is
            // disabled. Do not mistake that for a request to delete the results.
            if ($own_result && !empty($league['declaration_enabled'])
                && ($selected || $saved_in_this_post) && !$this->declaration_accepted($league))
            {
                $errors[] = $this->language->lang('OSL_ERR_DECLARATION_REQUIRED');
            }
            if (!$own_result && array_diff($selected, array_keys($saved_in_this_post)))
            {
                $errors[] = $this->language->lang('OSL_ERR_ADD_OTHER_RESULT');
            }
            if ($selected && $league['groups_enabled'])
            {
                $group = trim($this->request->variable('osl_shooter_group', '', true));
                if (utf8_strlen(html_entity_decode($group, ENT_QUOTES, 'UTF-8')) > 20)
                {
                    $errors[] = $this->language->lang('OSL_ERR_GROUP_LENGTH');
                }
            }
            foreach ($selected as $id)
            {
                if (!isset($league['competitions'][$id]))
                {
                    $errors[] = $this->language->lang('OSL_ERR_INVALID_COMPETITION');
                    continue;
                }
                $comp = $league['competitions'][$id];
                if (result_markers::submitted($league, $markers, $id, $saved_in_this_post[$id]['result_marker'] ?? '') === null)
                {
                    $errors[] = $this->language->lang('OSL_ERR_MARKER');
                }
                $date = $this->parse_date((string) ($dates[$id] ?? ''), true);
                $round = $date ? $this->manager->get_round_index_for_date($date, (int) $league['start_date'], (int) $league['duration_months']) : 0;
                // Dates are stored at noon, not at the actual shooting time. Compare local days.
                if ($date && $this->format_date($date) > $today)
                {
                    $errors[] = $this->e($comp['title']) . ': ' . $this->language->lang('OSL_ERR_FUTURE_DATE');
                }
                elseif (!$round)
                {
                    $errors[] = $this->e($comp['title']) . ': ' . $this->language->lang('OSL_ERR_DATE_OUT_OF_RANGE');
                }
                else
                {
                    if (isset($saved_in_this_post[$id]))
                    {
                        if (!$can_move_result && $round !== (int) $saved_in_this_post[$id]['round_index'])
                        {
                            $errors[] = $this->e($comp['title']) . ': ' . $this->language->lang('OSL_ERR_PERIOD_CLOSED');
                        }
                    }
                    else
                    {
                        $allowed_round = !empty($previous_choices[$id])
                            ? (int) $windows['previous']
                            : (int) $windows['current'];
                        if (!$allowed_round || $round !== $allowed_round)
                        {
                            $errors[] = $this->e($comp['title']) . ': ' . $this->language->lang('OSL_ERR_PERIOD_CLOSED');
                        }
                        elseif (!empty($previous_choices[$id]))
                        {
                            // HTML date limits are not security checks: validate the late shooting date server-side.
                            $previous_bounds = $windows['rounds'][$allowed_round];
                            $earliest = $this->previous_round_earliest_date(
                                $previous_bounds, (int) ($league['extension_days'] ?? 0)
                            );
                            if ($date < $earliest)
                            {
                                $errors[] = $this->e($comp['title']) . ': ' . $this->language->lang(
                                    'OSL_ERR_PREVIOUS_DATE_LIMIT',
                                    $this->format_date($earliest),
                                    $this->format_date((int) $previous_bounds['end_ts'])
                                );
                            }
                        }
                    }
                    $sql = 'SELECT result_id FROM ' . $this->results_table . '
                        WHERE ' . $this->db->sql_in_set('league_id', [(int) $league['league_id']]) . '
                        AND ' . $this->db->sql_in_set('competition_id', [$id]) . '
                        AND ' . $this->db->sql_in_set('user_id', [$shooter_id]) . '
                        AND ' . $this->db->sql_in_set('round_index', [$round]);
                    if (isset($saved_in_this_post[$id]))
                    {
                        $sql .= ' AND ' . $this->db->sql_in_set('result_id', [(int) $saved_in_this_post[$id]['result_id']], true);
                    }
                    $res = $this->db->sql_query_limit($sql, 1);
                    $duplicate = $this->db->sql_fetchrow($res);
                    $this->db->sql_freeresult($res);
                    if ($duplicate)
                    {
                        $errors[] = $this->e($comp['title']) . ': ' . $this->language->lang('OSL_ERR_DUPLICATE_PERIOD');
                    }
                }
                if ($shooter_id <= 1)
                {
                    $errors[] = $this->language->lang('OSL_ERR_PERMISSION');
                }
                foreach ($comp['fields_schema'] as $index => $field)
                {
                    $value = trim((string) ($scores[$id][$index] ?? ''));
                    $decimal_enabled = !empty($field['decimal_enabled']);
                    $normalized = str_replace(',', '.', $value);
                    $score = (float) $normalized;
                    $valid_format = preg_match($decimal_enabled
                        ? '/^-?[0-9]+(?:\\.[0-9])?$/D'
                        : '/^-?[0-9]+$/D', $normalized) === 1;
                    $valid_score = $valid_format && $this->valid_score_precision($score, $decimal_enabled);
                    if (!$valid_score)
                    {
                        $errors[] = $this->e($comp['title']) . ': ' . $this->language->lang(
                            $decimal_enabled ? 'OSL_ERR_SCORE_PRECISION_DECIMAL' : 'OSL_ERR_SCORE_PRECISION_INTEGER',
                            $this->e($field['name'])
                        );
                    }
                    elseif ($score < (float) $field['min'] - 0.000001
                        || $score > (float) $field['max'] + 0.000001)
                    {
                        $errors[] = $this->e($comp['title']) . ': ' . $this->language->lang('OSL_ERR_SCORE_RANGE', $this->e($field['name']), $field['min'], $field['max']);
                    }
                    if (!empty($field['ten_x_enabled']))
                    {
                        $x_value = trim((string) ($tenx[$id][$index] ?? '0'));
                        if ($x_value === '')
                        {
                            $x_value = '0';
                        }
                        $max_x = $this->tenx_shot_limit($field);
                        if ($valid_score)
                        {
                            $max_x = (int) max(0, min($max_x, floor($score / 10)));
                        }
                        if (!ctype_digit($x_value) || (int) $x_value > $max_x)
                        {
                            $errors[] = $this->e($comp['title']) . ': ' . $this->language->lang('OSL_ERR_TENX_RANGE', $this->e($field['name']), $max_x);
                        }
                    }
                }
            }
        }
        // A result submission constitutes the post content, even without a message.
        // Only waive phpBB's empty-message warning, not unrelated validation errors.
        if ($league
            && in_array($mode, ['reply', 'quote', 'edit'], true)
            && $post_id !== $first_id
            && $this->request->is_set_post('osl_form_results')
            && $this->request->variable('message', '', true) === '')
        {
            // A form marker alone is insufficient: at least one real competition
            // must be selected. Other OSL validation (scores, dates, duplicates)
            // above continues to apply normally.
            foreach ($this->submitted_competition_ids() as $competition_id)
            {
                if (isset($league['competitions'][$competition_id]))
                {
                    $empty_message_error = $this->language->lang('TOO_FEW_CHARS');
                    $errors = array_values(array_filter($errors, static function ($error) use ($empty_message_error) {
                        return $error !== $empty_message_error;
                    }));
                    break;
                }
            }
        }

        $event['error'] = $errors;
    }

    /** Capture actual sporting changes, with the names and values at save time. */
    protected function correction_changes(array $competition, array $previous, array $next): array
    {
        $changes = [];
        $name = (string) $competition['title'];
        $add = static function ($label, $before, $after) use (&$changes) {
            $changes[] = ['label' => $label, 'before' => (string) $before, 'after' => (string) $after];
        };
        $precision = $this->competition_has_decimal_scores($competition) ? 1 : 0;
        if (($previous['result_marker'] ?? '') !== $next['result_marker'])
        {
            $before = json_decode($previous['result_marker'] ?? '', true);
            $after = json_decode($next['result_marker'], true);
            $changes[] = ['kind' => 'marker', 'label' => $name, 'before' => $before, 'after' => $after];
        }
        if ((float) $previous['total_score'] !== (float) $next['total_score'])
        {
            $add($name, number_format((float) $previous['total_score'], $precision, '.', ''),
                number_format((float) $next['total_score'], $precision, '.', ''));
        }
        $old_scores = json_decode((string) $previous['scores_data'], true) ?: [];
        $new_scores = json_decode((string) $next['scores_data'], true) ?: [];
        $old_x = json_decode((string) $previous['x_scores_data'], true) ?: [];
        $new_x = json_decode((string) $next['x_scores_data'], true) ?: [];
        $multiple = count($competition['fields_schema']) > 1;
        foreach ($competition['fields_schema'] as $index => $field)
        {
            $label = $name . ($multiple ? ' – ' . $field['name'] : '');
            $digits = !empty($field['decimal_enabled']) ? 1 : 0;
            if ($multiple && (float) ($old_scores[$index] ?? 0) !== (float) ($new_scores[$index] ?? 0))
            {
                $add($label, number_format((float) ($old_scores[$index] ?? 0), $digits, '.', ''),
                    number_format((float) ($new_scores[$index] ?? 0), $digits, '.', ''));
            }
            if (!empty($field['ten_x_enabled']) && (int) ($old_x[$index] ?? 0) !== (int) ($new_x[$index] ?? 0))
            {
                $add($label . ' – X', (int) ($old_x[$index] ?? 0), (int) ($new_x[$index] ?? 0));
            }
        }
        if ((int) $previous['round_date'] !== (int) $next['round_date'])
        {
            $changes[] = ['label' => $name, 'kind' => 'date',
                'before' => $this->format_date((int) $previous['round_date']),
                'after' => $this->format_date((int) $next['round_date'])];
        }
        return $changes;
    }

    public function submit_post_save_data($event)
    {
        $mode = $event['mode'];
        $data = $event['data'];
        $topic_id = (int) ($data['topic_id'] ?? 0);
        $post_id = (int) ($data['post_id'] ?? 0);
        $forum_id = (int) ($data['forum_id'] ?? 0);
        $first_id = $this->get_first_post_id($topic_id, $data);
        $league = $this->manager->get_league_by_topic($topic_id);

        if (($mode === 'post' || ($mode === 'edit' && $post_id === $first_id)) &&
            $this->creator_permissions->can_create($forum_id) && $this->request->is_set_post('osl_enabled') &&
            $this->request->is_set_post('osl_form_league'))
        {
            $marker_options = $this->marker_options($league ?? []);
            if ($league && !$this->same_marker_fields($league, $marker_options))
            {
                return;
            }
            $sql_ary = [
                'topic_id' => $topic_id,
                'league_author_id' => $league ? (int) $league['league_author_id'] : (int) $data['poster_id'],
                // Use exactly the subject submitted and accepted by phpBB.
                'title' => (string) $event['subject'],
                'short_name' => $this->request->variable('osl_short_name', '', true),
                'marker_options' => json_encode($marker_options, JSON_UNESCAPED_UNICODE),
                'start_date' => $this->parse_start_month($this->request->variable('osl_start_date', '')),
                'duration_months' => $this->posted_league_integer('osl_duration_months'),
                'best_rounds_count' => $this->posted_league_integer('osl_best_rounds'),
                'extension_days' => $this->posted_league_integer('osl_extension_days'),
                'groups_enabled' => json_encode($this->request->is_set_post('osl_groups_enabled')),
                // Keep the text whether or not the instruction is enabled.
                'reply_instructions' => $this->request->is_set_post('osl_reply_instructions')
                    ? $this->request->untrimmed_variable('osl_reply_instructions', '', true)
                    : (string) ($league['reply_instructions'] ?? ''),
                'reply_instructions_enabled' => $this->request->is_set_post('osl_instructions_enabled') ? 1 : 0,
                'author_edit_results' => $this->request->is_set_post('osl_author_edit_results') ? 1 : 0,
                'declaration_enabled' => $this->request->is_set_post('osl_declaration_enabled') ? 1 : 0,
                'declaration_text' => $this->request->untrimmed_variable('osl_declaration_text', '', true),
            ];
            $this->db->sql_transaction('begin');
            if ($league)
            {
                // Immutable settings are never rewritten on an existing league.
                unset($sql_ary['start_date'], $sql_ary['duration_months'], $sql_ary['groups_enabled']);
                $this->db->sql_query('UPDATE ' . $this->leagues_table . ' SET ' . $this->db->sql_build_array('UPDATE', $sql_ary) . ' WHERE league_id = ' . (int) $league['league_id']);
                $league_id = (int) $league['league_id'];
            }
            else
            {
                $this->db->sql_query('INSERT INTO ' . $this->leagues_table . ' ' . $this->db->sql_build_array('INSERT', $sql_ary));
                $league_id = (int) $this->db->sql_nextid();
            }
            foreach ($this->posted_competitions() as $position => $comp)
            {
                $comp_sql = [
                    'league_id' => $league_id,
                    'title' => $comp['name'],
                    'sort_order' => $position,
                    'fields_schema' => json_encode($comp['fields_schema'], JSON_UNESCAPED_UNICODE),
                ];
                if ($comp['standings_options'] !== null)
                {
                    $comp_sql['standings_options'] = json_encode($comp['standings_options']);
                }
                if ($comp['id'])
                {
                    unset($comp_sql['fields_schema'], $comp_sql['sort_order']);
                    $this->db->sql_query('UPDATE ' . $this->competitions_table . ' SET ' . $this->db->sql_build_array('UPDATE', $comp_sql) . ' WHERE ' . $this->db->sql_in_set('competition_id', [$comp['id']]) . ' AND ' . $this->db->sql_in_set('league_id', [$league_id]));
                }
                else
                {
                    $this->db->sql_query('INSERT INTO ' . $this->competitions_table . ' ' . $this->db->sql_build_array('INSERT', $comp_sql));
                }
            }
            $this->db->sql_transaction('commit');
            return;
        }

        if (!$league || $mode === 'post' || ($mode === 'edit' && $post_id === $first_id) || !$this->request->is_set_post('osl_form_results'))
        {
            return;
        }
        if ($mode === 'reply' && $this->pending_group_change !== null
            && $this->pending_group_change['league_id'] === (int) $league['league_id']
            && (int) $data['poster_id'] === (int) $this->user->data['user_id'])
        {
            $change = $this->pending_group_change;
            $this->pending_group_change = null;
            $this->db->sql_query('UPDATE ' . $this->results_table .
                ' SET ' . $this->db->sql_build_array('UPDATE', ['shooter_group' => $change['group']]) .
                ' WHERE ' . $this->db->sql_in_set('league_id', [$change['league_id']]) . ' AND ' . $this->db->sql_in_set('user_id', [$change['user_id']]));
            return;
        }
        $selected = $this->submitted_competition_ids();
        $old = $this->result_by_post($post_id);
        $own_result = (int) $data['poster_id'] === (int) $this->user->data['user_id'];
        if (!$own_result && array_diff($selected, array_keys($old)))
        {
            return;
        }
        if ($own_result && !empty($league['declaration_enabled'])
            && ($selected || $old) && !$this->declaration_accepted($league))
        {
            return;
        }
        $dates = $this->request->variable('osl_date', ['']);
        $scores = $this->request->variable('osl_score', [['']]);
        $tenx = $this->request->variable('osl_tenx', [['']]);
        $shooter_id = (int) $data['poster_id'];
        $group = $league['groups_enabled']
            ? trim($this->request->variable('osl_shooter_group', '', true))
            : '';

        // Resolve all destination rounds before changing any stored results.
        $result_updated_at = $this->osl_now();
        $today = $this->format_date($result_updated_at);
        $result_periods = [];
        $posted_markers = $this->request->variable('osl_marker', ['']);
        $result_markers = [];
        foreach ($selected as $comp_id)
        {
            $date = $this->parse_date((string) ($dates[$comp_id] ?? ''), true);
            $round = $date ? $this->manager->get_round_index_for_date(
                $date, (int) $league['start_date'], (int) $league['duration_months']
            ) : 0;
            $result_markers[$comp_id] = result_markers::submitted($league, $posted_markers, $comp_id, $old[$comp_id]['result_marker'] ?? '');
            if (!$round || $this->format_date($date) > $today || $result_markers[$comp_id] === null)
            {
                return;
            }
            $result_periods[$comp_id] = [$date, $round];
        }

        // Keep a precise real save order, independent of phpBB post edits.
        $real_saved_time = microtime(true);
        $result_saved_at = (int) $real_saved_time;
        $result_saved_usec = (int) (($real_saved_time - $result_saved_at) * 1000000);
        $correction_changes = [];
        $this->db->sql_transaction('begin');
        if ($this->correction_comment !== '' && $selected && $league['groups_enabled'])
        {
            $old_group = $this->get_shooter_group((int) $league['league_id'], $shooter_id);
            if ($group !== $old_group)
            {
                $correction_changes[] = ['kind' => 'group', 'label' => '', 'before' => $old_group, 'after' => $group];
            }
        }
        foreach ($old as $comp_id => $row)
        {
            if (!in_array($comp_id, $selected, true))
            {
                if ($this->correction_comment !== '' && isset($league['competitions'][$comp_id]))
                {
                    $correction_changes[] = ['label' => $league['competitions'][$comp_id]['title'],
                        'before' => $row['total_score'], 'after' => '–'];
                }
                $this->db->sql_query('DELETE FROM ' . $this->results_table . ' WHERE result_id = ' . (int) $row['result_id']);
            }
        }
        foreach ($selected as $comp_id)
        {
            if (!isset($league['competitions'][$comp_id]))
            {
                continue;
            }
            [$date, $round] = $result_periods[$comp_id];
            $score_map = [];
            $tenx_map = [];
            $total = 0.0;
            $total_x = 0;
            foreach ($league['competitions'][$comp_id]['fields_schema'] as $index => $field)
            {
                $value = (float) str_replace(',', '.', (string) ($scores[$comp_id][$index] ?? '0'));
                $score_map[$index] = $value;
                $total += $value;
                if (!empty($field['ten_x_enabled']))
                {
                    $x_value = (int) ($tenx[$comp_id][$index] ?? 0);
                    $tenx_map[$index] = $x_value;
                    $total_x += $x_value;
                }
            }
            $sql_ary = [
                'league_id' => (int) $league['league_id'],
                'competition_id' => $comp_id,
                'post_id' => $post_id,
                'user_id' => (int) $data['poster_id'],
                'shooter_group' => $group,
                'round_date' => $date,
                'round_index' => $round,
                'scores_data' => json_encode($score_map, JSON_UNESCAPED_UNICODE),
                'x_scores_data' => json_encode($tenx_map, JSON_UNESCAPED_UNICODE),
                'total_score' => round($total, 2),
                'total_x' => $total_x,
                'result_marker' => $result_markers[$comp_id],
            ];
            $previous = $old[$comp_id] ?? null;
            // Compare actual sporting results, not the text of the phpBB post.
            // JSON numbers may be stored as integers or floats; compare numerically.
            if ($previous !== null
                && ($previous['result_marker'] ?? '') === $result_markers[$comp_id]
                && (int) $previous['round_date'] === $date
                && (int) $previous['round_index'] === $round
                && (json_decode((string) $previous['scores_data'], true) ?? []) == $score_map
                && (json_decode((string) $previous['x_scores_data'], true) ?? []) == $tenx_map)
            {
                continue;
            }
            // Store a snapshot only when the participant submits/changes a result.
            // A third-party correction never creates or replaces their declaration.
            if ($own_result && !empty($league['declaration_enabled']))
            {
                $sql_ary['accepted_declaration'] = (string) $league['declaration_text'];
            }
            elseif ($previous === null)
            {
                $sql_ary['accepted_declaration'] = '';
            }
            $sql_ary['result_updated_at'] = $result_updated_at;
            $sql_ary['result_saved_at'] = $result_saved_at;
            $sql_ary['result_saved_usec'] = $result_saved_usec;
            $sql_ary['result_actor_id'] = (int) $this->user->data['user_id'];
            // 1 = new result; 2 = existing result modified; 0 = unknown legacy history.
            $sql_ary['result_change_kind'] = $previous === null ? 1 : 2;
            if ($previous !== null)
            {
                $correction_changes = array_merge($correction_changes,
                    $this->correction_changes($league['competitions'][$comp_id], $previous, $sql_ary));
                $this->db->sql_query('UPDATE ' . $this->results_table . ' SET ' . $this->db->sql_build_array('UPDATE', $sql_ary) . ' WHERE result_id = ' . (int) $previous['result_id']);
            }
            else
            {
                $this->db->sql_query('INSERT INTO ' . $this->results_table . ' ' . $this->db->sql_build_array('INSERT', $sql_ary));
            }
        }
        if ($correction_changes)
        {
            $this->db->sql_query('INSERT INTO ' . $this->corrections_table . ' ' .
                $this->db->sql_build_array('INSERT', [
                    'league_id' => (int) $league['league_id'],
                    'post_id' => $post_id,
                    'actor_id' => (int) $this->user->data['user_id'],
                    'actor_name' => (string) $this->user->data['username'],
                    'own_result' => $own_result ? 1 : 0,
                    'changed_at' => $result_updated_at,
                    'changes_data' => json_encode($this->correction_comment === '' ? $correction_changes : [
                        'changes' => $correction_changes,
                        'comment' => html_entity_decode($this->correction_comment, ENT_QUOTES, 'UTF-8'),
                    ], JSON_UNESCAPED_UNICODE),
                ]));
        }
        // Changing the user's club affects all previous results in this league,
        // across all disciplines. It never splits their ranking or point totals.
        if ($selected && $league['groups_enabled'])
        {
            $this->db->sql_query('UPDATE ' . $this->results_table .
                ' SET ' . $this->db->sql_build_array('UPDATE', ['shooter_group' => $group]) .
                ' WHERE ' . $this->db->sql_in_set('league_id', [(int) $league['league_id']]) .
                ' AND ' . $this->db->sql_in_set('user_id', [$shooter_id]));
        }
        $this->db->sql_transaction('commit');
    }

    public function delete_posts_remove_results($event)
    {
        $ids = $event['post_ids'];
        if ($ids)
        {
            $this->db->sql_query('DELETE FROM ' . $this->corrections_table . ' WHERE ' . $this->db->sql_in_set('post_id', $ids));
            $this->db->sql_query('DELETE FROM ' . $this->results_table . ' WHERE ' . $this->db->sql_in_set('post_id', $ids));
        }
    }

    public function delete_topics_remove_leagues($event)
    {
        $ids = $event['topic_ids'];
        if (!$ids)
        {
            return;
        }
        $res = $this->db->sql_query('SELECT league_id FROM ' . $this->leagues_table . ' WHERE ' . $this->db->sql_in_set('topic_id', $ids));
        $league_ids = [];
        while ($row = $this->db->sql_fetchrow($res))
        {
            $league_ids[] = (int) $row['league_id'];
        }
        $this->db->sql_freeresult($res);
        if (!$league_ids)
        {
            return;
        }
        $this->db->sql_query('DELETE FROM ' . $this->corrections_table . ' WHERE ' . $this->db->sql_in_set('league_id', $league_ids));
        $this->db->sql_query('DELETE FROM ' . $this->results_table . ' WHERE ' . $this->db->sql_in_set('league_id', $league_ids));
        $this->db->sql_query('DELETE FROM ' . $this->competitions_table . ' WHERE ' . $this->db->sql_in_set('league_id', $league_ids));
        $this->db->sql_query('DELETE FROM ' . $this->leagues_table . ' WHERE ' . $this->db->sql_in_set('league_id', $league_ids));
    }

    /**
     * Keep the original league topic post (rules) immediately below the standings.
     * Retain phpBB's native post rendering, permissions, attachments and pagination.
     * Repeat an approved rules post on later pages, without duplicating it within a page.
     */
    public function viewtopic_pin_league_rules($event)
    {
        $topic = $event['topic_data'];
        $topic_id = (int) $topic['topic_id'];
        $first_id = (int) ($topic['topic_first_post_id'] ?? 0);
        $original_posts = $event['post_list'];
        if (!$first_id || !$original_posts || !$this->get_cached_league($topic_id)
            || $this->request->variable('view', '') === 'print')
        {
            return;
        }

        // phpBB may populate the list in reverse key order for its reverse-query optimisation.
        // Preserve the actual display order of every reply.
        $ordered_posts = $original_posts;
        ksort($ordered_posts, SORT_NUMERIC);
        $ordered_posts = array_map('intval', array_values($ordered_posts));
        if (!in_array($first_id, $ordered_posts, true))
        {
            // Only bring in a post outside the normal page selection if it is approved
            // and belongs to this topic. Never bypass moderation visibility.
            $res = $this->db->sql_query('SELECT post_id FROM ' . POSTS_TABLE . '
                WHERE ' . $this->db->sql_in_set('post_id', [$first_id]) . '
                    AND ' . $this->db->sql_in_set('topic_id', [$topic_id]) . '
                    AND post_visibility = ' . ITEM_APPROVED);
            $visible = $this->db->sql_fetchrow($res);
            $this->db->sql_freeresult($res);
            if (!$visible)
            {
                return;
            }

            // Extend only the core post-ID predicate; preserve all remaining SQL
            // conditions (including the user join and any other extension restrictions).
            $sql_ary = $event['sql_ary'];
            $predicate = $this->db->sql_in_set('p.post_id', $original_posts);
            $where = $sql_ary['WHERE'];
            if (strpos($where, $predicate) !== 0
                || !preg_match('/^\s+AND\b/i', substr($where, strlen($predicate))))
            {
                return;
            }
            $sql_ary['WHERE'] = '(' . $predicate . ' OR (' .
                $this->db->sql_in_set('p.post_id', [$first_id]) . '
                AND ' . $this->db->sql_in_set('p.topic_id', [$topic_id]) . '
                AND p.post_visibility = ' . ITEM_APPROVED . '))' . substr($where, strlen($predicate));
            $event['sql_ary'] = $sql_ary;
        }

        $replies = array_values(array_filter($ordered_posts, static function ($post_id) use ($first_id) {
            return $post_id !== $first_id;
        }));
        $event['post_list'] = array_merge([$first_id], $replies);
    }

    public function viewtopic_preload_league_data($event)
    {
        $topic_id = (int) $event['topic_data']['topic_id'];
        $league = $this->get_cached_league($topic_id);
        if (!$league)
        {
            return;
        }
        $this->cached_rounds[$topic_id] = $this->manager->generate_rounds((int) $league['start_date'], (int) $league['duration_months']);
        $this->cached_standings[$topic_id] = $this->manager->get_league_standings($league);
        $this->assign_topic_standings($topic_id, $league);
        $ids = $event['post_list'];
        if ($ids)
        {
            $res = $this->db->sql_query('SELECT * FROM ' . $this->results_table . ' WHERE ' . $this->db->sql_in_set('post_id', $ids));
            while ($row = $this->db->sql_fetchrow($res))
            {
                $this->cached_post_results[(int) $row['post_id']][(int) $row['competition_id']] = $row;
            }
            $this->db->sql_freeresult($res);
            $res = $this->db->sql_query('SELECT * FROM ' . $this->corrections_table . ' WHERE ' .
                $this->db->sql_in_set('post_id', $ids) . ' ORDER BY correction_id ASC');
            while ($row = $this->db->sql_fetchrow($res))
            {
                $this->cached_post_corrections[(int) $row['post_id']][] = $row;
            }
            $this->db->sql_freeresult($res);
        }
    }

    /** Render the standings once per topic page, regardless of post order or pagination. */
    protected function assign_topic_standings(int $topic_id, array $league): void
    {
        $rounds = $this->cached_rounds[$topic_id] ?? [];
        $standings_vars = ['S_OSL_TOPIC_STANDINGS' => true];
        $short_name = trim((string) ($league['short_name'] ?? ''));
        $heading = $short_name !== ''
            ? $this->language->lang('OSL_STANDINGS_SHORT', $short_name)
            : $this->language->lang('OSL_STANDINGS_TITLE');
        $standings_vars['OSL_STANDINGS_HEADING'] = $this->e($heading);
        // One export group for the entire league, not one per competition.
        $standings_vars['U_OSL_EXPORT_CSV'] = $this->controller_helper->route('tennano_osl_export', ['topic_id' => $topic_id, 'format' => 'csv']);
        $standings_vars['U_OSL_EXPORT_PDF'] = $this->controller_helper->route('tennano_osl_export', ['topic_id' => $topic_id, 'format' => 'pdf']);
        $standings_vars['S_OSL_HAS_GROUPS'] = (bool) $league['groups_enabled'];
        $duration_months = (int) $league['duration_months'];
        $configured_best = (int) $league['best_rounds_count'];
        // 0 means all rounds count towards the best-round total.
        $effective_best = $configured_best > 0 ? min($configured_best, $duration_months) : $duration_months;
        $standings_vars['OSL_BEST_TOTAL_LABEL'] = $this->e($effective_best < $duration_months
            ? $this->language->lang('OSL_COL_TOTAL_BEST', $effective_best, $duration_months)
            : $this->language->lang('OSL_COL_TOTAL'));

        // Short table headers as in the league score sheet. For leagues longer
        // than 12 months also keep the year to distinguish repeated months.
        $table_month_names = [
            'Jan' => $this->language->lang('OSL_MONTH_JAN'),
            'Feb' => $this->language->lang('OSL_MONTH_FEB'),
            'Mar' => $this->language->lang('OSL_MONTH_MAR'),
            'Apr' => $this->language->lang('OSL_MONTH_APR'),
            'May' => $this->language->lang('OSL_MONTH_MAY'),
            'Jun' => $this->language->lang('OSL_MONTH_JUN'),
            'Jul' => $this->language->lang('OSL_MONTH_JUL'),
            'Aug' => $this->language->lang('OSL_MONTH_AUG'),
            'Sep' => $this->language->lang('OSL_MONTH_SEP'),
            'Oct' => $this->language->lang('OSL_MONTH_OCT'),
            'Nov' => $this->language->lang('OSL_MONTH_NOV'),
            'Dec' => $this->language->lang('OSL_MONTH_DEC'),
        ];
        $competition_updates = $this->manager->get_competition_results_updated_at((int) $league['league_id']);
        foreach ($league['competitions'] as $comp_id => $comp)
        {
            $updated = $competition_updates[$comp_id] ?? null;
            $has_tenx = $this->manager->competition_has_tenx($comp);
            $options = $comp['standings_options'] ?? standings_options::DEFAULTS;
            $table = [
                'NAME' => $this->e($comp['title']),
                'UPDATED' => $updated !== null
                    ? $this->e($this->manager->format_competition_update($updated, $this->language))
                    : '',
                'HAS_TENX' => $has_tenx,
                'SHOW_SUM_X' => $has_tenx && $options['tenx_best']['show'],
                'TIEBREAK_SUM_X' => $options['tenx_best']['tiebreak'],
                'SHOW_TOTAL_ALL' => $options['total_all']['show'],
                'TIEBREAK_TOTAL_ALL' => $options['total_all']['tiebreak'],
                'SHOW_AVERAGE' => $options['average']['show'],
                'TIEBREAK_AVERAGE' => $options['average']['tiebreak'],
                'SHOW_STARTS' => $options['starts']['show'],
                'TIEBREAK_STARTS' => $options['starts']['tiebreak'],
                'HAS_STANDINGS' => !empty($this->cached_standings[$topic_id][$comp_id]),
                'rounds' => [],
                'standings' => [],
            ];
            foreach ($rounds as $round)
            {
                $label_parts = explode(' ', $round['label'], 2);
                $short_label = $table_month_names[$label_parts[0]] ?? $label_parts[0];
                if ($duration_months > 12 && isset($label_parts[1]))
                {
                    $short_label .= ' ' . $label_parts[1];
                }
                $table['rounds'][] = ['LABEL' => $this->e($short_label), 'FULL_DATE' => $round['full_date']];
            }
            foreach (($this->cached_standings[$topic_id][$comp_id] ?? []) as $player)
            {
                $standing = [
                    'RANK' => $player['rank'],
                    'GROUP' => $this->e($player['group']),
                    'USERNAME' => get_username_string('full', $player['user_id'], $player['username'], $player['user_colour']),
                    'TOTAL_BEST' => $player['total_best'],
                    'TENX_BEST' => $player['tenx_best'],
                    'TOTAL_ALL' => $player['total_all'],
                    'STARTS' => $player['starts'],
                    'AVERAGE' => number_format($player['average'], 2, ',', ''),
                    'scores' => [],
                ];
                foreach ($rounds as $index => $round)
                {
                    $has_round = array_key_exists($index, $player['round_scores']);
                    $post_id = $player['round_post_ids'][$index] ?? 0;
                    $marker = result_markers::current($league, $player['round_markers'][$index] ?? '');
                    $standing['scores'][] = result_markers::display($marker) + [
                        'VALUE' => $has_round ? $player['round_scores'][$index] : '–',
                        'TENX' => $has_round ? (int) ($player['round_tenx'][$index] ?? 0) : '–',
                        'U_POST' => $post_id > 0
                            ? append_sid($this->phpbb_root_path . 'viewtopic.' . $this->php_ext, 'p=' . $post_id) . '#p' . $post_id
                            : '',
                    ];
                }
                $table['standings'][] = $standing;
            }
            // Explicit nested template blocks keep the standings independent of postrow.
            $table_rounds = $table['rounds'];
            $table_standings = $table['standings'];
            unset($table['rounds'], $table['standings']);
            $this->template->assign_block_vars('osl_tables', $table);
            foreach ($table_rounds as $round)
            {
                $this->template->assign_block_vars('osl_tables.rounds', $round);
            }
            foreach ($table_standings as $standing)
            {
                $scores = $standing['scores'];
                unset($standing['scores']);
                $this->template->assign_block_vars('osl_tables.standings', $standing);
                foreach ($scores as $score)
                {
                    $this->template->assign_block_vars('osl_tables.standings.scores', $score);
                }
            }
        }
        foreach (result_markers::legend($league) as $marker)
        {
            $this->template->assign_block_vars('osl_marker_legend', [
                'COLOR' => $marker['color'],
                'LABEL' => $this->e($marker['label']),
            ]);
        }
        $this->template->assign_vars($standings_vars);
    }

    public function show_result_attachment_thumbnail($event)
    {
        $attachment = $event['attachment'];
        $post_id = (int) ($attachment['post_msg_id'] ?? 0);
        if ($event['preview'] || !empty($attachment['in_message'])
            || empty($this->cached_post_results[$post_id]) || !$this->user->optionget('viewimg'))
        {
            return;
        }

        $block = $event['block_array'];
        $extension = $attachment['extension'];
        $extensions = $event['extensions'];
        if (!empty($block['S_DENIED']) || !empty($block['S_THUMBNAIL'])
            || empty($block['U_DOWNLOAD_LINK'])
            || ($extensions[$extension]['display_cat'] ?? false) != ATTACHMENT_CATEGORY_IMAGE)
        {
            return;
        }

        // Preview raster images through phpBB's download endpoint, even in link-only mode.
        $mime = strtolower((string) ($attachment['mimetype'] ?? ''));
        if (!in_array($mime, ['image/jpeg', 'image/pjpeg', 'image/png', 'image/x-png',
            'image/gif', 'image/webp', 'image/bmp', 'image/avif'], true))
        {
            return;
        }

        $block['THUMB_IMAGE'] = $block['U_INLINE_LINK'] ?? $block['U_DOWNLOAD_LINK'];
        if (!empty($block['S_FILE']))
        {
            $block['U_DOWNLOAD_LINK'] .= '&amp;mode=view';
        }
        $block['S_THUMBNAIL'] = true;
        unset($block['S_IMAGE'], $block['S_FILE']);
        $event['block_array'] = $block;
    }

    public function viewtopic_modify_post_row($event)
    {
        $row = $event['row'];
        $topic = $event['topic_data'];
        $post_row = $event['post_row'];
        $topic_id = (int) $topic['topic_id'];
        $post_id = (int) $row['post_id'];
        $league = $this->get_cached_league($topic_id);
        if (!$league)
        {
            return;
        }
        $rounds = $this->cached_rounds[$topic_id] ?? [];
        if ($post_id !== (int) $topic['topic_first_post_id'] && !empty($this->cached_post_results[$post_id]))
        {
            // The round labels in storage are language-neutral (e.g. "Nov 2026").
            // Translate them only when rendering, using the viewer's phpBB language.
            $month_keys = [
                'Jan' => 'OSL_MONTH_JAN', 'Feb' => 'OSL_MONTH_FEB',
                'Mar' => 'OSL_MONTH_MAR', 'Apr' => 'OSL_MONTH_APR',
                'May' => 'OSL_MONTH_MAY', 'Jun' => 'OSL_MONTH_JUN',
                'Jul' => 'OSL_MONTH_JUL', 'Aug' => 'OSL_MONTH_AUG',
                'Sep' => 'OSL_MONTH_SEP', 'Oct' => 'OSL_MONTH_OCT',
                'Nov' => 'OSL_MONTH_NOV', 'Dec' => 'OSL_MONTH_DEC',
            ];
            $post_row['S_OSL_HAS_POST_RESULT'] = true;
            // The standings are now present on this very topic page.
            $post_row['U_OSL_STANDINGS'] = $this->e(
                '#osl-standings'
            );
            $post_row['osl_post_result_groups'] = [];
            $post_row['osl_post_declarations'] = [];
            $declarations = [];
            $group_indexes = [];
            foreach ($this->cached_post_results[$post_id] as $comp_id => $result)
            {
                if (!isset($league['competitions'][$comp_id]))
                {
                    continue;
                }

                $declaration = (string) ($result['accepted_declaration'] ?? '');
                if ($declaration !== '' && !isset($declarations[$declaration]))
                {
                    $declarations[$declaration] = true;
                    $post_row['osl_post_declarations'][] = ['TEXT' => $this->e($declaration)];
                }

                $round_index = (int) $result['round_index'];
                $round_label = $rounds[$round_index]['label'] ?? '#' . $round_index;
                $label_parts = explode(' ', $round_label, 2);
                if (isset($month_keys[$label_parts[0]]))
                {
                    $round_label = $this->language->lang($month_keys[$label_parts[0]])
                        . (isset($label_parts[1]) ? ' ' . $label_parts[1] : '');
                }

                $date = (new \DateTimeImmutable('@' . (int) $result['round_date']))
                    ->setTimezone(new \DateTimeZone('Europe/Warsaw'))->format('d.m.Y');
                $group = (string) $result['shooter_group'];
                // A reply can contain results for distinct shooting dates or rounds.
                // Keep those in separate sections rather than showing a false shared date.
                $key = $round_index . '|' . $date . '|' . $group;
                if (!isset($group_indexes[$key]))
                {
                    $group_indexes[$key] = count($post_row['osl_post_result_groups']);
                    $post_row['osl_post_result_groups'][] = [
                        'LEAGUE' => $this->e($league['title']),
                        'DATE' => $date,
                        'ROUND' => $this->e($round_label),
                        'NICK' => $this->e((string) ($row['username'] ?? $row['post_username'] ?? '')),
                        'GROUP' => $this->e($group),
                        'HAS_GROUP' => !empty($league['groups_enabled']) && $group !== '',
                        'competitions' => [],
                    ];
                }

                $competition = $league['competitions'][$comp_id];
                $series = [];
                if (count($competition['fields_schema']) > 1)
                {
                    $scores = json_decode($result['scores_data'] ?? '', true);
                    $tenx = json_decode($result['x_scores_data'] ?? '', true);
                    foreach ($competition['fields_schema'] as $index => $field)
                    {
                        if (!isset($scores[$index]) || !is_numeric($scores[$index]))
                        {
                            continue;
                        }
                        $series[] = [
                            'NAME' => $this->e($field['name']),
                            'SCORE' => number_format((float) $scores[$index], !empty($field['decimal_enabled']) ? 1 : 0, '.', ''),
                            'HAS_TENX' => !empty($field['ten_x_enabled']) && isset($tenx[$index]),
                            'TENX' => (int) ($tenx[$index] ?? 0),
                        ];
                    }
                }
                $marker = result_markers::current($league, $result['result_marker'] ?? '');
                $post_row['osl_post_result_groups'][$group_indexes[$key]]['competitions'][] = result_markers::display($marker) + [
                    'NAME' => $this->e($competition['title']),
                    'HAS_SERIES' => (bool) $series,
                    'series' => $series,
                    'TOTAL' => number_format((float) $result['total_score'],
                        $this->competition_has_decimal_scores($competition) ? 1 : 0, '.', ''),
                    'HAS_TENX' => $this->manager->competition_has_tenx($competition),
                    'TENX' => (int) ($result['total_x'] ?? 0),
                ];
            }
        }
        elseif ($post_id !== (int) $topic['topic_first_post_id'] && !empty($post_row['MESSAGE']))
        {
            // Recognise the complete two-line notice, including notices created
            // before this presentation was added. Ordinary replies stay unchanged.
            $plain = html_entity_decode(strip_tags(preg_replace('~<br\s*/?>~i', "\n", $post_row['MESSAGE'])), ENT_QUOTES, 'UTF-8');
            $plain = trim($plain);
            if (preg_match('~\A(?:Użytkownik [^\r\n]+ (?:dodał|zmienił|usunął) (?:swoją grupę|grupę użytkownika) [^\r\n]+\.|User [^\r\n]+ (?:added|changed|removed) [^\r\n]+group[^\r\n]*\.)\s*\r?\n\s*(?:Dnia \d{2}\.\d{2}\.\d{4} o godz\.|On \d{2}\.\d{2}\.\d{4} at) \d{2}:\d{2}\.\z~u', $plain))
            {
                $post_row['S_OSL_GROUP_NOTICE'] = true;
                $post_row['OSL_GROUP_NOTICE_LEAGUE'] = $this->e($league['title']);
                $post_row['OSL_GROUP_NOTICE_TEXT'] = $post_row['MESSAGE'];
                $post_row['MESSAGE'] = '';
                $post_row['U_OSL_STANDINGS'] = $this->e(
                    '#osl-standings'
                );
            }
        }
        $post_row['osl_post_corrections'] = [];
        foreach ($this->cached_post_corrections[$post_id] ?? [] as $correction)
        {
            $date = (new \DateTimeImmutable('@' . (int) $correction['changed_at']))
                ->setTimezone(new \DateTimeZone('Europe/Warsaw'));
            $entry = [
                'HEADING' => $this->e(!empty($correction['own_result'])
                    ? $this->language->lang('OSL_CORRECTION_OWN')
                    : $this->language->lang('OSL_CORRECTION_OTHER', $correction['actor_name'])),
                'DATE' => $this->e($this->language->lang('OSL_GROUP_POST_DATE', $date->format('d.m.Y'), $date->format('H:i'))),
                'changes' => [],
            ];
            $details = json_decode((string) $correction['changes_data'], true) ?: [];
            $entry['COMMENT'] = $this->e($details['comment'] ?? '');
            $entry['HAS_COMMENT'] = $entry['COMMENT'] !== '';
            if ($entry['HAS_COMMENT'])
            {
                $entry['NOTE_FROM'] = $this->e($this->language->lang('OSL_CORRECTION_NOTE_FROM', $correction['actor_name']));
            }
            foreach ($details['changes'] ?? $details as $change)
            {
                $label = (string) $change['label'];
                if (($change['kind'] ?? '') === 'marker')
                {
                    $label .= ' – ' . $this->language->lang('OSL_MARKER');
                    foreach (['before', 'after'] as $side)
                    {
                        $option = $change[$side];
                        $change[$side] = $option ? $option['label'] . ' (' . $this->language->lang('OSL_COLOR_' . strtoupper($option['color'])) . ')' : '–';
                    }
                }
                if (($change['kind'] ?? '') === 'group')
                {
                    $label = $this->language->lang('OSL_COL_GROUP');
                }
                if (($change['kind'] ?? '') === 'date')
                {
                    $label .= ' – ' . $this->language->lang('OSL_POST_MATCH_DATE');
                }
                $entry['changes'][] = [
                    'LABEL' => $this->e($label),
                    'BEFORE' => $this->e($change['before']),
                    'AFTER' => $this->e($change['after']),
                ];
            }
            if ($entry['changes'])
            {
                $post_row['osl_post_corrections'][] = $entry;
            }
        }
        $event['post_row'] = $post_row;
    }
}
