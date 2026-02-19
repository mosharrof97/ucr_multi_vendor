<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Coupon extends Model
{
    protected $fillable = [
        'company_id',
        'name',
        'code',
        'discount_type',
        'discount',
        'slug',
        'is_active',
    ];

    public function order(){
        return $this->HasMany(Order::class);
    }
}
