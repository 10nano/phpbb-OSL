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

        $sql = 'SELECT COUNT(DISTINCT t.topic_id) AS total_topics
            FROM ' . TOPICS_TABLE . ' t
            INNER JOIN ' . FORUMS_TABLE . ' f
                ON f.forum_id = t.forum_id
            INNER JOIN ' . $creator_table . ' p
                ON p.forum_id = f.forum_id
            WHERE f.forum_type = ' . FORUM_POST;
        $result = $db->sql_query($sql);
        $total_topics = (int) $db->sql_fetchfield('total_topics');
        $db->sql_freeresult($result);

        if ($total_topics > 0 && $start >= $total_topics)
        {
            $start = (int) (floor(($total_topics - 1) / $per_page) * $per_page);
        }

        $sql = 'SELECT DISTINCT t.topic_id, t.forum_id, t.topic_title, t.topic_time,
                f.forum_name, f.left_id
            FROM ' . TOPICS_TABLE . ' t
            INNER JOIN ' . FORUMS_TABLE . ' f
                ON f.forum_id = t.forum_id
            INNER JOIN ' . $creator_table . ' p
                ON p.forum_id = f.forum_id
            WHERE f.forum_type = ' . FORUM_POST . '
            ORDER BY f.left_id ASC, f.forum_name ASC, t.topic_time DESC, t.topic_id DESC';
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
        }

        foreach ($topics as $topic)
        {
            $topic_id = (int) $topic['topic_id'];
            $forum_id = (int) $topic['forum_id'];

            $template->assign_block_vars('topicrow', [
                'TOPIC_TITLE' => utf8_htmlspecialchars((string) $topic['topic_title'], ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'),
                'FORUM_NAME' => utf8_htmlspecialchars((string) $topic['forum_name'], ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'),
                'U_TOPIC' => append_sid("{$phpbb_root_path}viewtopic.$phpEx", 't=' . $topic_id),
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

        $pagination = $phpbb_container->get('pagination');
        $pagination->generate_template_pagination(
            $this->u_action,
            'pagination',
            'start',
            $total_topics,
            $per_page,
            $start
        );
    }
}
