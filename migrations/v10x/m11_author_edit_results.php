<?php

namespace tennano\osl\migrations\v10x;

/** Optional per-league permission for the league author to correct results. */
class m11_author_edit_results extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\\tennano\\osl\\migrations\\v10x\\m10_result_change_actor'];
    }

    public function update_schema()
    {
        return [
            'add_columns' => [
                $this->table_prefix . 'osl_leagues' => [
                    'author_edit_results' => ['USINT', 0],
                ],
            ],
        ];
    }

    public function revert_schema()
    {
        return [
            'drop_columns' => [
                $this->table_prefix . 'osl_leagues' => ['author_edit_results'],
            ],
        ];
    }
}
