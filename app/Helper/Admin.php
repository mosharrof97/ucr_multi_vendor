<?php

use Illuminate\Support\Facades\Auth;
use Illuminate\Validation\ValidationException;
use App\Models\Admin;
use Illuminate\Support\Collection;
use Illuminate\Support\Facades\Route;
use Illuminate\Support\Str;
use App\Models\SocialMedia;
use App\Models\Contact;
use App\Models\Order;
use App\Models\Category;
use App\Models\About;
use App\Models\Banner;

/**==================== Admin Panel Start ====================**/ 
function getAdmin()
{
    $settings = Admin::first();    
    
    return $settings;
}

function getAdminLogo()
{
    static $settings;

    if (empty($settings)) {
        $settings = Admin::first();
    }

    $appLogo = isset($settings->logo) ? asset($settings->logo) : asset('assets/backend/img/logo.png');

    return $appLogo;
}


function getLogInAdminUser()
{
    return Auth::guard('web')->user(); 
}

function banner(){
    $banner = Banner::first();
    // $image = $banner ? asset('assets/img/admin/banner/'.$banner->image) : asset('assets/visa/images/background/page-title.jpg');
    $image = $banner ? $banner->image : 'assets/frontend/media/rwsl0rej/bg2.jpg';
    return $image;
}

function adminSetting($type)
{
    $setting = Setting::where('type',$type)->first();
    return $setting;
}

function socialMedia($name)
{
    $socialMedia = SocialMedia::where('name',$name)->first();
    return $socialMedia;
}

function adminUnSeenOrderCount()
{
    $unseen = Order::where('is_seen',false)->count();
    return $unseen ; 
}

function adminUnSeenContactCount()
{
    $unseen = Contact::where('is_seen',false)->count();
    return $unseen ; 
}



function about(){
    $about = About::first();
    return $about;
}



/**==================== Admin Panel End ====================**/ 