<?php

namespace tennano\osl\service;

class standings_options
{
    /** Optional columns, in the order used to break ties. */
    public const DEFAULTS = [
        'tenx_best' => ['show' => true, 'tiebreak' => true],
        'total_all' => ['show' => false, 'tiebreak' => false],
        'starts' => ['show' => true, 'tiebreak' => false],
        'average' => ['show' => false, 'tiebreak' => false],
    ];

    public static function normalize(array $options): array
    {
        $normalized = self::DEFAULTS;
        foreach ($normalized as $key => &$column)
        {
            $show = (bool) ($options[$key]['show'] ?? $column['show']);
            $column = [
                'show' => $show,
                'tiebreak' => $show && (bool) ($options[$key]['tiebreak'] ?? $column['tiebreak']),
            ];
        }
        unset($column);
        return $normalized;
    }
}
