<?php

namespace tennano\osl\service;

class result_markers
{
    // Background and contrasting text, shared by the picker, posts and standings.
    const PALETTE = [
        'green' => ['#178342', '#ffffff'], 'yellow' => ['#ffdf40', '#000000'],
        'blue' => ['#2355a0', '#ffffff'], 'red' => ['#a72e36', '#ffffff'],
        'orange' => ['#ff963f', '#000000'], 'purple' => ['#66358a', '#ffffff'],
        'teal' => ['#006b70', '#ffffff'], 'pink' => ['#f3a5cc', '#000000'],
        'brown' => ['#70452e', '#ffffff'], 'gray' => ['#555555', '#ffffff'],
        'black' => ['#222222', '#ffffff'], 'white' => ['#ffffff', '#000000'],
    ];

    public static function choices(array $league, string $saved): array
    {
        $options = json_decode($league['marker_options'] ?? '', true) ?: [];
        if ($saved !== '')
        {
            $options[] = json_decode($saved, true);
        }
        $choices = [];
        foreach ($options as $option)
        {
            if (isset(self::PALETTE[$option['color'] ?? '']) && isset($option['label']))
            {
                $snapshot = json_encode($option, JSON_UNESCAPED_UNICODE);
                $choices[hash('sha256', $snapshot)] = $snapshot;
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
        return $posted[$id] === '' ? '' : (self::choices($league, $saved)[$posted[$id]] ?? null);
    }

    public static function display(string $snapshot): array
    {
        $option = json_decode($snapshot, true);
        $colors = self::PALETTE[$option['color'] ?? ''] ?? null;
        return [
            'MARKER_STYLE' => $colors ? 'background-color:' . $colors[0] . ' !important;color:' . $colors[1] . ' !important' : '',
            'MARKER_LABEL' => $colors ? htmlspecialchars($option['label'], ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8') : '',
        ];
    }
}
