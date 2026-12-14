<?php

namespace tennano\osl\migrations\v10x;

class m8_standings_options extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\tennano\osl\migrations\v10x\m7_creator_overview'];
    }

    public function update_schema()
    {
        return [
            'add_columns' => [
                $this->table_prefix . 'osl_competitions' => [
                    'standings_options' => ['VCHAR:255', ''],
                ],
            ],
        ];
    }

    public function revert_schema()
    {
        return [
            'drop_columns' => [
                $this->table_prefix . 'osl_competitions' => ['standings_options'],
            ],
        ];
    }
}
