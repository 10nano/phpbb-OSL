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
    'ACP_OSL_CREATOR_OVERVIEW' => 'Berechtigungen zum Erstellen von Ligen',
    'ACP_OSL_CREATOR_OVERVIEW_EXPLAIN' => 'Die Übersicht zeigt die Foren mit vergebenen Berechtigungen zum Erstellen von Ligen, ihre Themen und die berechtigten Benutzer.',
    'ACP_OSL_CREATOR_MANAGE_HINT' => 'Wenn du Berechtigungen erteilen oder ändern möchtest, öffne das betreffende Forum und wähle <strong>[Ligaersteller verwalten]</strong>.',
    'ACP_OSL_CREATOR_REFRESH' => 'Aktualisieren',
    'ACP_OSL_CREATOR_TOPIC' => 'Thema',
    'ACP_OSL_CREATOR_FORUM' => 'Forum',
    'ACP_OSL_CREATOR_USERS' => 'Berechtigte Benutzer',
    'ACP_OSL_CREATOR_NO_TOPICS' => 'Keine Themen',
    'ACP_OSL_CREATOR_OVERVIEW_EMPTY' => 'Es wurden keine Berechtigungen zum Erstellen von Ligen vergeben.',
]);
