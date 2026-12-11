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
    'ACP_OSL_CREATOR_OVERVIEW' => 'Oprávnění tvůrců lig',
    'ACP_OSL_CREATOR_OVERVIEW_EXPLAIN' => 'Přehled zobrazuje fóra s uděleným oprávněním k vytváření lig, jejich témata a uživatele s tímto oprávněním.',
    'ACP_OSL_CREATOR_MANAGE_HINT' => 'Chcete-li udělit nebo změnit oprávnění, otevřete příslušné fórum a zvolte <strong>[Správa tvůrců lig]</strong>.',
    'ACP_OSL_CREATOR_REFRESH' => 'Aktualizovat',
    'ACP_OSL_CREATOR_TOPIC' => 'Téma',
    'ACP_OSL_CREATOR_FORUM' => 'Fórum',
    'ACP_OSL_CREATOR_USERS' => 'Oprávnění uživatelé',
    'ACP_OSL_CREATOR_NO_TOPICS' => 'Žádná témata',
    'ACP_OSL_CREATOR_OVERVIEW_EMPTY' => 'Nikomu nebylo uděleno oprávnění k vytváření lig.',
]);
