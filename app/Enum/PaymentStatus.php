<?php

namespace App\Enum;

enum PaymentStatus: string
{
    case NO_PAYMENT  = '0';
    case PENDING     = '1';
    case COMPLETE    = '2';
    case INCOMPLETE  = '3';
    case FAILED      = '4';
}
