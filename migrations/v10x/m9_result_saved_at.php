<?php

namespace tennano\osl\migrations\v10x;

/** Keep real submission order independent of the simulated OSL clock. */
class m9_result_saved_at extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\\tennano\\osl\\migrations\\v10x\\m8_result_updated_at'];
    }

    public function update_schema()
    {
        return [
            'add_columns' => [
                $this->table_prefix . 'osl_results' => [
                    // Zero denotes a legacy result; phpBB post dates provide a fallback.
                    'result_saved_at' => ['TIMESTAMP', 0],
                    'result_saved_usec' => ['UINT', 0],
                ],
            ],
        ];
    }

    public function revert_schema()
    {
        return [
            'drop_columns' => [
                $this->table_prefix . 'osl_results' => ['result_saved_at', 'result_saved_usec'],
            ],
        ];
    }
}
