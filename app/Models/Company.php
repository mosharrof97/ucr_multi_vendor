<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\DB;

class Company extends Model
{
    use HasFactory;
    protected $fillable = [
        'name',
        'username',
        'phone',
        'email',
        'address',
        'thana',
        'district',
        'logo',
        'favicon',
        'info',
        'map',
    ];

    // public function users()
    // {
    //     return $this->belongsToMany(User::class)->withPivot('role');
    // }

    
    
    public function user(): HasOne
    {
        return $this->hasOne(User::class, 'company_id');
    }
}
