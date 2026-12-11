<?php

if (!defined('IN_PHPBB'))
{
    exit;
}

if (empty($lang) || !is_array($lang))
{
    $lang = [];
}

$lang = array_merge($lang, [
    'ACP_OSL_TITLE' => 'Online Shooting League',
    'ACP_OSL_CREATOR_OVERVIEW' => 'League creator permissions',
    'ACP_OSL_CREATOR_OVERVIEW_EXPLAIN' => 'This overview lists forums with league creator assignments, their topics and the users with an assignment.',
    'ACP_OSL_CREATOR_MANAGE_HINT' => 'To grant or change permissions, open the relevant forum and select <strong>Manage league creators</strong>.',
    'ACP_OSL_CREATOR_REFRESH' => 'Refresh',
    'ACP_OSL_CREATOR_TOPIC' => 'Topic',
    'ACP_OSL_CREATOR_FORUM' => 'Forum',
    'ACP_OSL_CREATOR_USERS' => 'Users with permission',
    'ACP_OSL_CREATOR_NO_TOPICS' => 'No topics yet',
    'ACP_OSL_CREATOR_OVERVIEW_EMPTY' => 'No league creator permissions have been assigned.',
]);
