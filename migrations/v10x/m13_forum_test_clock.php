<?php

namespace tennano\osl\migrations\v10x;

class m13_forum_test_clock extends \phpbb\db\migration\migration
{
    public static function depends_on()
    {
        return ['\\tennano\\osl\\migrations\\v10x\\m12_participant_declaration', '\\tennano\\osl\\migrations\\v10x\\m5_test_clock_acp'];
    }

    public function update_data()
    {
        return [
            ['config.add', ['tennano_osl_test_clock_forum', 0]],
        ];
    }
}
