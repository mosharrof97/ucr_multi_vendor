<?php

namespace App\Http\Controllers\Admin;

use App\Models\Admin;
use App\Models\Thana;
use App\Models\District;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

class CompanyInfoController extends Controller
{
    public function create()
    {
        $districts = District::all();
        $thana = Thana::all();
        $info = Admin::orderBy('id', 'desc')->first();

        return view('admin.page.company_setup.companyInfo', compact(['districts', 'info', 'thana']));
    }

    public function store(Request $request)
    {

        $validateCheck = [
            'name' => ['required', 'string', 'max:255'],
            'slogan' => ['nullable', 'string','max:100'],
            'phone' => ['required', 'max:15'],
            'email' => ['required', 'string', 'email', 'max:50'], //'unique:'.CompanyInfo::class],
            'address' => ['required', 'string', 'max:255'],
            'thana' => ['nullable','string'],
            'district' => ['nullable','string'],
            'map' => ['nullable', 'url', 'max:255'],
        ];

        if($request->hasFile('logo')){
            $validate['logo'] = ['required', 'image', 'mimes:jpeg,jpg,png,gif', 'max:2048', 'dimensions:min_width=200,min_height=200'];
        }

        if($request->hasFile('favicon')){
            $validate['favicon'] = ['required', 'image', 'mimes:ico,jpeg,jpg,png', 'max:512', 'dimensions:max_width=64,max_height=64'];
        }

        $request->validate($validateCheck);

        $logoPath = '';
        if ($request->hasFile('logo')) {

            $oldLogoPath = public_path($request->old_logo);
            if (file_exists($oldLogoPath) && is_file($oldLogoPath)) {
                unlink($oldLogoPath);
            }
            $file = $request->file('logo');
            $logoName = 'logo_'.time().'-'.rand(10000, 1000000).'.'.$file->Extension();
            $file->move(public_path('assets/upload/logo'), $logoName);
            $logoPath = 'assets/upload/logo/'.$logoName;
            
        } else {
            $logoPath = $request->old_logo;
        }

        $faviconPath = '';
        if ($request->hasFile('favicon')) {

            $oldFaviconPath = public_path($request->old_favicon);
            if (file_exists($oldFaviconPath) && is_file($oldFaviconPath)) {
                unlink($oldFaviconPath);
            }

            $faviconFile = $request->file('favicon');
            $faviconName = 'favicon_'.time().'-'.rand(10000, 1000000).'.'.$faviconFile->Extension();           
            $faviconFile->move(public_path('assets/upload/favicon'), $faviconName);
            $faviconPath = 'assets/upload/favicon/'.$faviconName;
        } else {
            $faviconPath = $request->old_favicon;
        }

        $data = [
            'name' => $request->name,
            'slogan'=>$request->slogan,
            'phone' => $request->phone,
            'email' => $request->email,
            'address' => $request->address,
            'thana' => $request->thana,
            'district' => $request->district,
            'logo' => $logoPath,
            'favicon' => $faviconPath,
            'map' => $request->map,
            'info' => $request->company_info,
        ];

        // dd($request->id);
        // $company = CompanyInfo::find($request->id);
        // $company->update($data);

        Admin::UpdateOrCreate(['id'=>$request->id],$data);
        
        return redirect()->route('admin.company_info')->with('success','Update successful!');
    }
    
}
