<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class SocialMedia extends Model
{
    use HasFactory;

    protected $fillable = [
        'name',        
        'url',        
        'icon',        
        'is_active',
        'created_by',
        'updated_by',
    ];

    protected $casts = [
        'name' => 'string',
        'is_active' => 'boolean', 
        'created_by' => 'integer',
        'updated_by' => 'integer' 
    ];

    protected static function boot()
    {
        parent::boot();

        static::creating(function ($model) {
            if (! $model->isDirty('created_by')) {
                $model->created_by = getLogInAdminUser()->id;
            }
            if (! $model->isDirty('updated_by')) {
                $model->updated_by = getLogInAdminUser()->id;
            }
        });

        static::updating(function ($model) {
            if (! $model->isDirty('updated_by') && Auth::check()) {
                $model->updated_by = getLogInAdminUser()->id;
            }
        });
    }
}
