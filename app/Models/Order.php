<?php

namespace App\Models;

use App\Enum\PaymentStatus;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Order extends Model
{
    protected $fillable = [
        'company_id',
        'event_id',
        'ticket_id',
        'coupon_id',
        'invoice',
        'firstName',
        'lastName',
        'gender',
        'date_of_birth',
        'nid',
        'phone',
        'email',
        'address',
        'tshirt',
        'institute',
        'image',
        'studentId',
        'uploadNID',

        'price',
        'discount',
        'coupon',
        'amount',
        'bib',

        'slug',
        'is_active',
        'is_seen',
        'status',
        'payment_status',
    ];

    protected $casts = [
        // 'payment_status' => PaymentStatus::class,
        'date_of_birth' => 'datetime',
    ];

    public function event(): BelongsTo
    {
        return $this->belongsTo(Event::class);
    }

    public function ticket(): BelongsTo
    {
        return $this->belongsTo(Ticket::class);
    }

    public function coupon(): BelongsTo
    {
        return $this->belongsTo(Coupon::class);
    }
}
