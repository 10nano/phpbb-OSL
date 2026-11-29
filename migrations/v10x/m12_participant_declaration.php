<?php

namespace tennano\osl\migrations\v10x;

/** Optional league declaration and the text actually accepted per result. */
class m12_participant_declaration extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\\tennano\\osl\\migrations\\v10x\\m11_author_edit_results'];
    }

    public function update_schema()
    {
        return [
            'add_columns' => [
                $this->table_prefix . 'osl_leagues' => [
                    'declaration_enabled' => ['USINT', 0],
                    'declaration_text' => ['MTEXT_UNI', ''],
                ],
                $this->table_prefix . 'osl_results' => [
                    'accepted_declaration' => ['MTEXT_UNI', ''],
                ],
            ],
        ];
    }

    public function revert_schema()
    {
        return [
            'drop_columns' => [
                $this->table_prefix . 'osl_leagues' => ['declaration_enabled', 'declaration_text'],
                $this->table_prefix . 'osl_results' => ['accepted_declaration'],
            ],
        ];
    }
}
