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
    'ACP_OSL_CREATOR_OVERVIEW' => 'Uprawnienia twórców lig',
    'ACP_OSL_CREATOR_OVERVIEW_EXPLAIN' => 'Uprawnienia są przypisywane do forum i obowiązują we wszystkich tematach w tym forum. Zestawienie pokazuje tematy w forach z nadanymi uprawnieniami oraz użytkowników, którzy mogą tam tworzyć ligi.',
    'ACP_OSL_CREATOR_TOPIC' => 'Temat',
    'ACP_OSL_CREATOR_FORUM' => 'Forum',
    'ACP_OSL_CREATOR_USERS' => 'Uprawnieni użytkownicy',
    'ACP_OSL_CREATOR_OVERVIEW_EMPTY' => 'Brak tematów w forach z nadanymi uprawnieniami twórców lig.',
]);
