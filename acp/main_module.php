<?php

namespace tennano\osl\acp;

class main_module
{
    public $u_action;
    public $tpl_name;
    public $page_title;

    public function main($id, $mode)
    {
        global $auth, $db, $phpbb_container, $phpbb_root_path, $phpEx, $request, $template, $user;

        $this->tpl_name = 'acp_osl_creator_overview';
        $this->page_title = 'ACP_OSL_CREATOR_OVERVIEW';
        $user->add_lang_ext('tennano/osl', 'info_acp_main');

        if (!$auth->acl_get('a_'))
        {
            trigger_error('NOT_AUTHORISED');
        }

        $creator_table = $phpbb_container->getParameter('tennano.osl.tables.forum_creators');
        $per_page = 50;
        $start = max(0, $request->variable('start', 0));

        // Use the forum as the starting point so new forums with no topics appear.
        $scope = ' FROM ' . FORUMS_TABLE . ' f
            LEFT JOIN ' . TOPICS_TABLE . ' t ON t.forum_id = f.forum_id
            WHERE f.forum_type = ' . FORUM_POST . '
                AND EXISTS (
                    SELECT 1
                    FROM ' . $creator_table . ' p
                    INNER JOIN ' . USERS_TABLE . ' u ON u.user_id = p.user_id
                    WHERE p.forum_id = f.forum_id
                )';

        $result = $db->sql_query('SELECT COUNT(*) AS total_rows' . $scope);
        $total_rows = (int) $db->sql_fetchfield('total_rows');
        $db->sql_freeresult($result);

        if ($total_rows > 0 && $start >= $total_rows)
        {
            $start = (int) (floor(($total_rows - 1) / $per_page) * $per_page);
        }

        $sql = 'SELECT t.topic_id, t.topic_title, f.forum_id, f.forum_name' . $scope . '
            ORDER BY f.left_id ASC, f.forum_id ASC, t.topic_time DESC, t.topic_id DESC';
        $result = $db->sql_query_limit($sql, $per_page, $start);

        $topics = [];
        $forum_ids = [];
        while ($row = $db->sql_fetchrow($result))
        {
            $topics[] = $row;
            $forum_ids[] = (int) $row['forum_id'];
        }
        $db->sql_freeresult($result);

        $creators_by_forum = [];
        $parents_by_forum = [];
        $forum_ids = array_values(array_unique($forum_ids));
        if ($forum_ids)
        {
            $sql = 'SELECT p.forum_id, u.user_id, u.username, u.user_colour
                FROM ' . $creator_table . ' p
                INNER JOIN ' . USERS_TABLE . ' u
                    ON u.user_id = p.user_id
                WHERE ' . $db->sql_in_set('p.forum_id', $forum_ids) . '
                ORDER BY p.forum_id ASC, u.username_clean ASC';
            $result = $db->sql_query($sql);
            while ($row = $db->sql_fetchrow($result))
            {
                $creators_by_forum[(int) $row['forum_id']][] = $row;
            }
            $db->sql_freeresult($result);

            // phpBB's forum tree stores each ancestor as a range containing its descendants.
            $sql = 'SELECT f.forum_id, parent.forum_name
                FROM ' . FORUMS_TABLE . ' f
                INNER JOIN ' . FORUMS_TABLE . ' parent
                    ON parent.left_id < f.left_id AND parent.right_id > f.right_id
                WHERE ' . $db->sql_in_set('f.forum_id', $forum_ids) . '
                ORDER BY f.forum_id ASC, parent.left_id ASC';
            $result = $db->sql_query($sql);
            while ($row = $db->sql_fetchrow($result))
            {
                $parents_by_forum[(int) $row['forum_id']][] = $row['forum_name'];
            }
            $db->sql_freeresult($result);
        }

        foreach ($topics as $topic)
        {
            $topic_id = (int) $topic['topic_id'];
            $forum_id = (int) $topic['forum_id'];
            $forum_path = $parents_by_forum[$forum_id] ?? [];
            $forum_path[] = $topic['forum_name'];

            $template->assign_block_vars('topicrow', [
                'TOPIC_TITLE' => utf8_htmlspecialchars((string) $topic['topic_title'], ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'),
                'FORUM_PATH' => utf8_htmlspecialchars(implode(' › ', $forum_path)),
                'U_TOPIC' => $topic_id ? append_sid("{$phpbb_root_path}viewtopic.$phpEx", 't=' . $topic_id) : '',
                'U_FORUM' => append_sid("{$phpbb_root_path}viewforum.$phpEx", 'f=' . $forum_id),
            ]);

            foreach ($creators_by_forum[$forum_id] ?? [] as $creator)
            {
                $template->assign_block_vars('topicrow.creators', [
                    'USERNAME' => get_username_string(
                        'full',
                        (int) $creator['user_id'],
                        $creator['username'],
                        $creator['user_colour']
                    ),
                ]);
            }
        }

        $template->assign_var('U_OSL_REFRESH', $this->u_action . '&amp;start=' . $start);

        $pagination = $phpbb_container->get('pagination');
        $pagination->generate_template_pagination(
            $this->u_action,
            'pagination',
            'start',
            $total_rows,
            $per_page,
            $start
        );
    }
}
