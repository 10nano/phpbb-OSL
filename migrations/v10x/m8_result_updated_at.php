<?php

namespace tennano\osl\migrations\v10x;

/** Preserve the real or simulated OSL clock at each result submission. */
class m8_result_updated_at extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\\tennano\\osl\\migrations\\v10x\\m7_reply_instructions_enabled'];
    }

    public function update_schema()
    {
        return [
            'add_columns' => [
                $this->table_prefix . 'osl_results' => [
                    // 0 = legacy result: the historical simulated time is unknown.
                    'result_updated_at' => ['TIMESTAMP', 0],
                ],
            ],
        ];
    }

    public function revert_schema()
    {
        return [
            'drop_columns' => [
                $this->table_prefix . 'osl_results' => ['result_updated_at'],
            ],
        ];
    }
}
