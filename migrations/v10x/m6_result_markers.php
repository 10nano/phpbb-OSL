<?php

namespace tennano\osl\migrations\v10x;

class m6_result_markers extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\\tennano\\osl\\migrations\\v10x\\m5_result_corrections'];
    }

    public function update_schema()
    {
        return ['add_columns' => [
            $this->table_prefix . 'osl_leagues' => ['marker_options' => ['MTEXT_UNI', '']],
            $this->table_prefix . 'osl_results' => ['result_marker' => ['TEXT_UNI', '']],
        ]];
    }

    public function revert_schema()
    {
        return ['drop_columns' => [
            $this->table_prefix . 'osl_leagues' => ['marker_options'],
            $this->table_prefix . 'osl_results' => ['result_marker'],
        ]];
    }
}
