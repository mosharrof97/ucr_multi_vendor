<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Payment extends Model
{
    protected $table = 'payments';

    protected $fillable = [
        'company_id',
        'event_id',
        'ticket_id',
        'order_id',
        'trnx_id',
        'amount',
        'currency',
        'status',
        'gateway',
        'payload',
        'slug',
    ];

    protected $casts = [
        'payload' => 'array',
        'amount'  => 'decimal:2',
    ];

    /*
    |--------------------------------------------------------------------------
    | Relationships
    |--------------------------------------------------------------------------
    */

    public function event()
    {
        return $this->belongsTo(Event::class);
    }

    public function order()
    {
        return $this->belongsTo(Order::class);
    }

    public function paymentInfo()
    {
        return $this->hasOne(PaymentInfo::class);
    }

    /*
    |--------------------------------------------------------------------------
    | Status Meaning
    |--------------------------------------------------------------------------
    | 0 = Pending
    | 1 = Cancelled
    | 2 = Success
    | 3 = Failed
    |--------------------------------------------------------------------------
    */
}
