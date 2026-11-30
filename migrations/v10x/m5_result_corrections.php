<?php

namespace tennano\osl\migrations\v10x;

class m5_result_corrections extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\\tennano\\osl\\migrations\\v10x\\m4_participant_declaration'];
    }

    public function update_schema()
    {
        return [
            'add_tables' => [
                $this->table_prefix . 'osl_corrections' => [
                    'COLUMNS' => [
                        'correction_id' => ['UINT', null, 'auto_increment'],
                        'league_id' => ['UINT', 0],
                        'post_id' => ['UINT', 0],
                        'actor_id' => ['UINT', 0],
                        'actor_name' => ['VCHAR_UNI:255', ''],
                        'own_result' => ['USINT', 0],
                        'changed_at' => ['TIMESTAMP', 0],
                        'changes_data' => ['MTEXT_UNI', ''],
                    ],
                    'PRIMARY_KEY' => 'correction_id',
                    'KEYS' => [
                        'post_id' => ['INDEX', 'post_id'],
                        'league_id' => ['INDEX', 'league_id'],
                    ],
                ],
            ],
        ];
    }

    public function revert_schema()
    {
        return ['drop_tables' => [$this->table_prefix . 'osl_corrections']];
    }
}
