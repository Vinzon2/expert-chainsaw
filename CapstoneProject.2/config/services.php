<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Third Party Services
    |--------------------------------------------------------------------------
    |
    | This file is for storing the credentials for third party services such
    | as Mailgun, Postmark, AWS and more. This file provides the de facto
    | location for this type of information, allowing packages to have
    | a conventional file to locate the various service credentials.
    |
    */

    'postmark' => [
        'key' => env('POSTMARK_API_KEY'),
    ],

    'resend' => [
        'key' => env('RESEND_API_KEY'),
    ],

    'ses' => [
        'key' => env('AWS_ACCESS_KEY_ID'),
        'secret' => env('AWS_SECRET_ACCESS_KEY'),
        'region' => env('AWS_DEFAULT_REGION', 'us-east-1'),
    ],

    'slack' => [
        'notifications' => [
            'bot_user_oauth_token' => env('SLACK_BOT_USER_OAUTH_TOKEN'),
            'channel' => env('SLACK_BOT_USER_DEFAULT_CHANNEL'),
        ],
    ],

    /*
    |--------------------------------------------------------------------------
    | External Subsystem APIs
    |--------------------------------------------------------------------------
    | External group systems provide APIs for reports. Once real endpoints are
    | ready, specify them via .env without modifying SafeTrack application logic.
    */
    'evatrack' => [
        'base_url' => env('EVATRACK_BASE_URL'),
        'api_url' => env('EVATRACK_API_URL'),
        'api_key' => env('EVATRACK_API_KEY'),
        'generate_report_url' => env('EVATRACK_GENERATE_REPORT_URL'),
    ],

    'resqperations' => [
        'base_url' => env('RESQPERATIONS_BASE_URL', env('RESQPERATION_BASE_URL', 'http://127.0.0.1:8000/api/v1')),
        'api_url' => env('RESQPERATIONS_API_URL', env('RESQPERATION_API_URL')),
        'api_key' => env('RESQPERATIONS_API_KEY', env('RESQPERATION_REPORT_API_KEY', env('RESQPERATION_API_KEY', '9b6b62d0f2e692dbe2fb9f9d57d27bc983a9220d099b56f3dc8f83ed4fbb7959'))),
    ],

    'trackingaid' => [
        'base_url' => env('TRACKINGAID_BASE_URL'),
        'api_url' => env('TRACKINGAID_API_URL'),
        'api_key' => env('TRACKINGAID_API_KEY'),
        'generate_report_url' => env('TRACKINGAID_GENERATE_REPORT_URL'),
    ],

];
