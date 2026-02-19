<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\SocialMedia;

class SocialMediaController extends Controller
{
    public function index()
    {
        return view('admin.page.social_media.index');
    }

    
    public function store(Request $request)
    {
        
        $request->validate([
            'name'=>['required','string'],
            'url'=>['required','url'],
        ]);
        
        $data = [
            'name'=>$request->name,
            'url'=>$request->url,
        ];

        SocialMedia::UpdateOrCreate(['name'=>$request->name,], $data);

        return redirect()->route('admin.social_media')->with('success','Successful!');
    }
}
