<?php

namespace tennano\osl\acp;

class main_info
{
    public function module()
    {
        return [
            'filename' => '\tennano\osl\acp\main_module',
            'title' => 'ACP_OSL_TITLE',
            'modes' => [
                'creator_overview' => [
                    'title' => 'ACP_OSL_CREATOR_OVERVIEW',
                    'auth' => 'ext_tennano/osl && acl_a_board',
                    'cat' => ['ACP_OSL_TITLE'],
                ],
            ],
        ];
    }
}
