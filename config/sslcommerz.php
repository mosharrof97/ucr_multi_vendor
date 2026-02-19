<?php

return [
    'store_id'       => env('SSLCOMMERZ_STORE_ID'),
    'store_password' => env('SSLCOMMERZ_STORE_PASSWORD'),
    'sandbox'        => env('SSLCOMMERZ_SANDBOX', true),

    'payment_url'    => env('SSLCOMMERZ_PAYMENT_URL'),
    'validation_url' => env('SSLCOMMERZ_VALIDATION_URL'),
];
