<?php

use App\Models\About;
use App\Models\Banner;
use App\Models\Company;
use App\Models\Contact;
use App\Models\Order;
use App\Models\SocialMedia;
use Illuminate\Support\Facades\Auth;

/**==================== Company Panel Start ====================**/
function getLogInCompanyUser()
{
    return Auth::guard('company')->user();
}

function getCompany()
{
    $settings = Company::find(getLogInCompanyUser()->company_id);

    return $settings;
}

function getCompanyLogo()
{
    static $settings;

    if (empty($settings)) {
        $settings = Company::find(getLogInCompanyUser()->company_id);
    }

    $appLogo = isset($settings->logo) ? asset($settings->logo) : asset('assets/backend/img/logo.png');

    return $appLogo;
}



// function companyBanner(){
//     $banner = Banner::first();
//     // $image = $banner ? asset('assets/img/Company/banner/'.$banner->image) : asset('assets/visa/images/background/page-title.jpg');
//     $image = $banner ? $banner->image : 'assets/frontend/media/rwsl0rej/bg2.jpg';
//     return $image;
// }

// function companySocialMedia($name)
// {
//     $socialMedia = SocialMedia::where('name',$name)->first();
//     return $socialMedia;
// }

function companyUnSeenOrderCount()
{
    $unseen = Order::where('is_seen', false)->count();

    return $unseen;
}

// function companyUnSeenContactCount()
// {
//     $unseen = Contact::where('is_seen',false)->count();
//     return $unseen ;
// }

// function companyAbout(){
//     $about = About::first();
//     return $about;
// }
