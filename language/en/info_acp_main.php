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
    'ACP_OSL_CREATOR_OVERVIEW_EXPLAIN' => 'Creator permissions are assigned per forum and apply to every topic in that forum. This overview lists the topics in forums with assigned creators and the users who can create leagues there.',
    'ACP_OSL_CREATOR_TOPIC' => 'Topic',
    'ACP_OSL_CREATOR_FORUM' => 'Forum',
    'ACP_OSL_CREATOR_USERS' => 'Users with permission',
    'ACP_OSL_CREATOR_OVERVIEW_EMPTY' => 'There are no topics in forums with assigned league creators.',
]);
