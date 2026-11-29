<?php

namespace tennano\osl\migrations\v10x;

/** Store the actual actor and kind of each result change. */
class m2_result_change_actor extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\\tennano\\osl\\migrations\\v10x\\m1_initial_schema'];
    }

    public function update_schema()
    {
        return [
            'add_columns' => [
                $this->table_prefix . 'osl_results' => [
                    'result_updated_at' => ['TIMESTAMP', 0],
                    'result_saved_at' => ['TIMESTAMP', 0],
                    'result_saved_usec' => ['UINT', 0],
                    'result_actor_id' => ['UINT', 0],
                    'result_change_kind' => ['USINT', 0],
                ],
            ],
        ];
    }

    public function revert_schema()
    {
        return [
            'drop_columns' => [
                $this->table_prefix . 'osl_results' => ['result_updated_at', 'result_saved_at', 'result_saved_usec', 'result_actor_id', 'result_change_kind'],
            ],
        ];
    }
}
