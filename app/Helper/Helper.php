<?php

use Illuminate\Support\Facades\Auth;
use Illuminate\Validation\ValidationException;
use App\Models\Company;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\Route;
use Illuminate\Support\Str;
use App\Models\Setting;
use App\Models\SocialMedia;
use App\Models\Contact;
use App\Models\Order;
use App\Models\Category;
use App\Models\SubCategory;
use App\Models\About;
use App\Models\Banner;

/**================================================ Dashboard Panel Start=============================================**/

/**====================================== Global =============================================**/
function isActive(...$routeNames)
{
    foreach ($routeNames as $routeName) {
        if (Route::is($routeName)) {
            return 'active text-info current';
        }
    }
    return '';
}

function generateUniqueSlug($model, $name)
{
    $name = Str::slug($name);
    $random = Str::random(20);
    $time = time();
    $slug = $name.'-'.$time.$random;
    $originalSlug = $slug;    
    $count = 1;

    while ($model::where('slug', $slug)->exists()) {
        $slug = $originalSlug . '-' . $count;
        $count++;
    }

    return $slug;
}

function path()
{
    return request()->segments();
}

function singlePath(){
    $segments = collect(request()->segments()); // প্রথম অংশ বাদ
    return $segments->slice(0, -1)->toArray(); // শেষ অংশ বাদ
}

function category()
{
    $category = Category::where('is_active',true)->where('status',1)->get();
    return $category;
}


/**====================================== Global =============================================**/

