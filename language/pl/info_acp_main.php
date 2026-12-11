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
    'ACP_OSL_CREATOR_OVERVIEW_EXPLAIN' => 'Zestawienie pokazuje fora z nadanymi uprawnieniami do tworzenia lig, ich tematy oraz użytkowników z przydziałem.',
    'ACP_OSL_CREATOR_MANAGE_HINT' => 'Aby nadać lub zmienić uprawnienia, przejdź do wybranego forum i wybierz <strong>[Zarządzaj twórcami lig]</strong>.',
    'ACP_OSL_CREATOR_REFRESH' => 'Odśwież',
    'ACP_OSL_CREATOR_TOPIC' => 'Temat',
    'ACP_OSL_CREATOR_FORUM' => 'Forum',
    'ACP_OSL_CREATOR_USERS' => 'Uprawnieni użytkownicy',
    'ACP_OSL_CREATOR_NO_TOPICS' => 'Brak tematów',
    'ACP_OSL_CREATOR_OVERVIEW_EMPTY' => 'Nie nadano uprawnień do tworzenia lig.',
]);
