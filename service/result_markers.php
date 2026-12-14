<?php

namespace tennano\osl\service;

class result_markers
{
    // Background and contrasting text, shared by the picker, posts and standings.
    const PALETTE = [
        'green' => ['#178342', '#ffffff'], 'yellow' => ['#ffdf40', '#000000'],
        'blue' => ['#2355a0', '#ffffff'], 'red' => ['#a72e36', '#ffffff'],
        'orange' => ['#ff963f', '#000000'], 'purple' => ['#66358a', '#ffffff'],
    ];

    public static function legend(array $league): array
    {
        $legend = [];
        foreach (json_decode($league['marker_options'] ?? '', true) ?: [] as $option)
        {
            $color = self::PALETTE[$option['color'] ?? ''][0] ?? null;
            if ($color !== null && is_string($option['label'] ?? null))
            {
                $legend[] = ['color' => $color, 'label' => $option['label']];
            }
        }
        return $legend;
    }

    public static function option_id(array $option): string
    {
        return $option['id'] ?? hash('sha256', json_encode($option, JSON_UNESCAPED_UNICODE));
    }

    public static function current(array $league, string $saved): string
    {
        $original = json_decode($saved, true);
        if (!isset($original['label']))
        {
            return $saved;
        }
        $id = self::option_id($original);
        $matches = [];
        foreach (json_decode($league['marker_options'] ?? '', true) ?: [] as $option)
        {
            if (self::option_id($option) === $id)
            {
                return json_encode($option, JSON_UNESCAPED_UNICODE);
            }
            // A result recoloured before stable IDs existed has only its name to match.
            if (!isset($original['id']) && $option['label'] === $original['label'])
            {
                $matches[] = $option;
            }
        }
        return count($matches) === 1 ? json_encode($matches[0], JSON_UNESCAPED_UNICODE) : $saved;
    }

    public static function choices(array $league, string $saved): array
    {
        $options = json_decode($league['marker_options'] ?? '', true) ?: [];
        if ($saved !== '')
        {
            $options[] = json_decode(self::current($league, $saved), true);
        }
        $choices = [];
        foreach ($options as $option)
        {
            if (isset(self::PALETTE[$option['color'] ?? '']) && isset($option['label']))
            {
                $snapshot = json_encode($option, JSON_UNESCAPED_UNICODE);
                $choices[self::option_id($option)] = $snapshot;
            }
        }
        return $choices;
    }

    public static function submitted(array $league, array $posted, int $id, string $saved): ?string
    {
        if (!isset($posted[$id]))
        {
            return $saved;
        }
        if ($posted[$id] === '')
        {
            return '';
        }
        $choice = self::choices($league, $saved)[$posted[$id]] ?? null;
        // A palette edit alone is not a participant's correction.
        return $choice === self::current($league, $saved) ? $saved : $choice;
    }

    public static function display(string $snapshot): array
    {
        $option = json_decode($snapshot, true);
        $colors = self::PALETTE[$option['color'] ?? ''] ?? null;
        return [
            'MARKER_STYLE' => $colors ? 'background-color:' . $colors[0] . ' !important;color:' . $colors[1] . ' !important' : '',
            'MARKER_LABEL' => $colors ? utf8_htmlspecialchars($option['label'], ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8') : '',
        ];
    }
}
