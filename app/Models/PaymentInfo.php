<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class PaymentInfo extends Model
{
    protected $table = 'payment_infos';

    protected $fillable = [
        'payment_id',

        // Transaction IDs
        'tran_id',
        'bank_tran_id',
        'val_id',

        // Financial
        'amount',
        'currency',
        'store_amount',

        // Customer Info
        'cus_name',
        'cus_email',
        'cus_phone',
        'cus_add1',

        // Gateway Info
        'card_type',
        'card_brand',
        'card_issuer',
        'card_issuer_country',
        'card_no',

        // Risk Info
        'risk_level',
        'risk_title',

        // Status
        'status',
        'status_message',

        // Timestamp
        'validated_at',

        // Full raw response
        'raw',

        'slug',
    ];

    protected $casts = [
        'raw'          => 'array',
        'validated_at' => 'datetime',
        'amount'       => 'decimal:2',
        'store_amount' => 'decimal:2',
    ];

    /*
    |--------------------------------------------------------------------------
    | Relationship
    |--------------------------------------------------------------------------
    */

    public function payment()
    {
        return $this->belongsTo(Payment::class);
    }
}
