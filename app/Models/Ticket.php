<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Str;

class Ticket extends Model
{
    protected $fillable = [
        'company_id',
        'event_id',
        'category_id',
        'distance_id',
        'price',
        'discount',
        'is_active',
        'slug',
    ];

    protected static function booted()
    {
        static::creating(function ($ticket) {
            if (empty($ticket->slug)) {
                // $ticket->slug = Str::slug($ticket->event_id.'-'.$ticket->category_id.'-'.$ticket->distance_id.'-'.time().'-'.rand(1000,9999));
                $ticket->slug = generateUniqueSlug(Ticket::class, 'ticket');
            }
        });
    }


    public function company()
    {
        return $this->belongsTo(Company::class);
    }

    public function event()
    {
        return $this->belongsTo(Event::class);
    }

    public function category()
    {
        return $this->belongsTo(Category::class);
    }

    public function distance()
    {
        return $this->belongsTo(Distance::class);
    }

    
    public function order(): HasMany
    {
        return $this->hasMany(Order::class);
    }
}
