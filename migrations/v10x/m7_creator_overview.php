<?php

namespace tennano\osl\migrations\v10x;

class m7_creator_overview extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\\tennano\\osl\\migrations\\v10x\\m6_result_markers'];
    }

    public function update_data()
    {
        return [
            ['module.add', [
                'acp',
                'ACP_CAT_DOT_MODS',
                'ACP_OSL_TITLE',
            ]],
            ['module.add', [
                'acp',
                'ACP_OSL_TITLE',
                [
                    'module_basename' => '\\tennano\\osl\\acp\\main_module',
                    'modes' => ['creator_overview'],
                ],
            ]],
        ];
    }

    public function revert_data()
    {
        return [
            ['module.remove', [
                'acp',
                'ACP_OSL_TITLE',
                [
                    'module_basename' => '\\tennano\\osl\\acp\\main_module',
                    'modes' => ['creator_overview'],
                ],
            ]],
            ['module.remove', ['acp', 'ACP_OSL_TITLE']],
        ];
    }
}
