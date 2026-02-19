<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;

class Event extends Model
{
    protected $fillable = [
        'company_id',
        'name',
        'uniqueid',
        'date',
        'location',
        'desc',
        'image',
        'slug',
        'is_active',
        'status',
        'created_by',
        'updated_by',
    ];

    protected $casts = [
        'name' => 'string',
        // 'price' => 'decimal',
        // 'discount' => 'decimal',
        'date' => 'date',
        'is_active' => 'boolean',
        'created_by' => 'integer',
        'updated_by' => 'integer',
    ];

    protected static function boot()
    {
        parent::boot();

        static::creating(function ($model) {
            if (! $model->isDirty('created_by')) {
                $model->created_by = getLogInCompanyUser()->id;
            }
            if (! $model->isDirty('updated_by')) {
                $model->updated_by = getLogInCompanyUser()->id;
            }
        });

        static::updating(function ($model) {
            if (! $model->isDirty('updated_by') && Auth::check()) {
                $model->updated_by = getLogInCompanyUser()->id;
            }
        });
    }

    public function ticket()
    {
        return $this->hasMany(Ticket::class);
    }
}
