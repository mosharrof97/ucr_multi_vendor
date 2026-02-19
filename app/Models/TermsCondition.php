<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class TermsCondition extends Model
{
    use HasFactory;

    protected $fillable = [
        'title',
        'desc',
        'is_active',
        'status',
        'created_by',
        'updated_by',
    ];

    protected $casts = [];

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
