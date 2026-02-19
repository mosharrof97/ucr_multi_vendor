<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;

class Category extends Model
{
    protected $fillable = [
        'company_id',
        'name',
        'slug',
        'is_active',
    ];

    protected $casts = [
        'name' => 'string',
        'is_active' => 'boolean', 
    ];

    // protected static function boot()
    // {
    //     parent::boot();

    //     static::creating(function ($model) {
    //         if (! $model->isDirty('created_by')) {
    //             $model->created_by = getLogInCompanyUser()->id;
    //         }
    //         if (! $model->isDirty('updated_by')) {
    //             $model->updated_by = getLogInCompanyUser()->id;
    //         }
    //     });

    //     static::updating(function ($model) {
    //         if (! $model->isDirty('updated_by') && Auth::check()) {
    //             $model->updated_by = getLogInCompanyUser()->id;
    //         }
    //     });
    // }

    

    public function event(){
        return $this->HasMany(Event::class);
    }
}
