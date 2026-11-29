<?php

if (!defined('IN_PHPBB'))
{
    exit;
}

$lang = array_merge($lang ?? [], [
    'ACP_TENNANO_OSL' => 'ONLINE SHOOTING LEAGUE',
    'ACP_TENNANO_OSL_CLOCK' => 'Debugging time changes',
    'ACP_TENNANO_OSL_CLOCK_EXPLAIN' => 'Time simulation tests OSL and optionally phpBB post timestamps. It does not change Windows or session time. It applies only to localhost requests (127.0.0.1 / ::1).',
    'ACP_TENNANO_OSL_CLOCK_SETTINGS' => 'Debug settings',
    'ACP_TENNANO_OSL_CLOCK_ENABLE' => 'Enable Debug',
    'ACP_TENNANO_OSL_CLOCK_ENABLE_EXPLAIN' => 'Debug enables local OSL time simulation. Turning it off restores real time and keeps the last test date saved.',
    'ACP_TENNANO_OSL_CLOCK_FORUM' => 'Apply test time to the whole board',
    'ACP_TENNANO_OSL_CLOCK_FORUM_EXPLAIN' => 'New topics, posts and edits tracked by phpBB use test time. Avoid moving time backwards on a board in use: post ordering and time limits may be affected. Disabling debug does not restore stored dates.',
    'ACP_TENNANO_OSL_CLOCK_DATE' => 'Test date',
    'ACP_TENNANO_OSL_CLOCK_TIME' => 'Test time (Europe/Warsaw)',
    'ACP_TENNANO_OSL_CLOCK_NOW' => 'Current real time',
    'ACP_TENNANO_OSL_CLOCK_ON' => 'Simulation is enabled',
    'ACP_TENNANO_OSL_CLOCK_ACTIVE' => 'Local OSL submission forms and deadline validation use the simulated time.',
    'ACP_TENNANO_OSL_CLOCK_NOT_LOCAL' => 'Non-local request',
    'ACP_TENNANO_OSL_CLOCK_NOT_LOCAL_EXPLAIN' => 'You can save the settings, but time simulation only applies while using localhost (127.0.0.1 / ::1).',
    'ACP_TENNANO_OSL_CLOCK_INVALID' => 'Enter a valid date and time (Europe/Warsaw).',
    'ACP_TENNANO_OSL_CLOCK_SAVED' => 'Test clock settings have been saved.',
]);
