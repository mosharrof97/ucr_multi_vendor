<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\About;
use Illuminate\Http\Request;

class AboutController extends Controller
{
    public function index()
    {
        $about = About::first();

        return view('admin.page.company_setup.about', compact('about'));
    }

    public function store(Request $request)
    {

        $validate = [
            'title' => ['required'],
            'meta_title' => ['required', 'string'],
            'desc' => ['required', 'string', 'max:3000'],
        ];

        $request->validate($validate);

        if ($request->hasFile('image')) {
            // if ($banner && $banner->image) {
            //     $oldImagePath = $banner->image;
            //     if (File::exists($oldImagePath)) {
            //         File::delete($oldImagePath);
            //     }
            // }

            $file = $request->file('image');
            $imageName = 'about' . time() . '_' . rand(10000, 1000000) . '.' . $file->extension();
                        
            $imageNamePath = 'assets/upload/about/'.$imageName;
            $file->move(public_path('assets/upload/about'), $imageName);
        }

        $data = [
            'title' => $request->title,
            'meta_title' => $request->meta_title,
            'desc' => $request->desc,
            'image' => $imageNamePath,
        ];

        About::updateOrCreate(['id' => $request->about_id], $data);

        return redirect()->route('admin.about')->with('success', 'Successful!');
    }
}
