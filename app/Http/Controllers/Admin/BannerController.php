<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Banner;
use File;
use Illuminate\Http\Request;

class BannerController extends Controller
{
    public function index()
    {
        $banner = Banner::first();

        return view('admin.page.company_setup.bannar', compact('banner'));
    }

    public function store(Request $request)
    {
        $validatedData = $request->validate([
            'image' => ['nullable', 'image', 'mimes:jpg,jpeg,png,webp'],
        ]);

        $banner = Banner::where('id', $request->banner_id)
            ->first();

        if (! $banner && $request->banner_id) {
            return redirect()->back()->with('error', 'You attempted to edit HTML!');
        }

        if ($request->hasFile('image')) {
            if ($banner && $banner->image) {
                $oldImagePath = $banner->image;
                if (File::exists($oldImagePath)) {
                    File::delete($oldImagePath);
                }
            }

            $file = $request->file('image');
            $imageName = 'banner_'.time().'_'.rand(10000, 1000000).'.'.$file->extension();

            $imageNamePath = 'assets/upload/banner/'.$imageName;
            $file->move(public_path('assets/upload/banner'), $imageName);
        }

        $validatedData = [
            'image' => $imageNamePath,
        ];
        Banner::updateOrCreate(
            ['id' => $request->banner_id],
            $validatedData
        );

        return redirect()->route('admin.banner')->with('success', 'create successful!');
    }
}
