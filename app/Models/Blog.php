<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class Blog extends Model
{
    use HasFactory;

    protected $fillable = [
        'company_id',
        'title',
        'desc',
        'image',
        'slug',
        'is_active',
        'status',
        'created_by',
        'updated_by',
    ];

    protected $casts = [
        'title'=> 'string',
        'desc'=> 'string',
        'image' => 'string',
        'slug' => 'string',
        'is_active' => 'boolean', 
        'status' => 'integer',
        'created_by' => 'integer',
        'updated_by' => 'integer', 
        'created_at' => 'datetime',
        'updated_at' => 'datetime',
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
}
