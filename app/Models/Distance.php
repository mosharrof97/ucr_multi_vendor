<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;

class Distance extends Model
{
    protected $fillable = [
        'company_id',
        'title',
        'title_key',
        'km',
        'is_active',
        'slug',
    ];
}
