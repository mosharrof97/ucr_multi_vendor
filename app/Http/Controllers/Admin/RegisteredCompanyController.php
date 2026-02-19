<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Company;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;
use Rules\Password;

class RegisteredCompanyController extends Controller
{
    public function index()
    {
        $company = Company::get();

        return view('admin.page.company.index', compact('company'));
    }

    public function create()
    {

        return view('admin.page.company.create');
    }

    public function store(Request $request)
    {
        $validateCheck = [
            'name' => ['required', 'string', 'max:255'],
            'username' => ['required', Rule::unique('companies', 'username')],
            'phone' => ['required', 'max:15'],
            'email' => ['required', 'string', 'email', 'max:50'],
            'address' => ['required', 'string', 'max:255'],
            'password' => ['required', 'confirmed'], // , Password::defaults()],
        ];

        if ($request->hasFile('logo')) {
            $validate['logo'] = ['required', 'image', 'mimes:jpeg,jpg,png,gif', 'max:2048', 'dimensions:min_width=200,min_height=200'];
        }

        if ($request->hasFile('favicon')) {
            $validate['favicon'] = ['required', 'image', 'mimes:ico,jpeg,jpg,png', 'max:512', 'dimensions:max_width=64,max_height=64'];
        }

        $request->validate($validateCheck);

        $logoPath = '';
        if ($request->hasFile('logo')) {

            $file = $request->file('logo');
            $logoName = 'logo_'.time().'-'.rand(10000, 1000000).'.'.$file->Extension();
            $file->move(public_path('assets/upload/logo'), $logoName);
            $logoPath = 'assets/upload/logo/'.$logoName;

        }

        $faviconPath = '';
        if ($request->hasFile('favicon')) {

            $faviconFile = $request->file('favicon');
            $faviconName = 'favicon_'.time().'-'.rand(10000, 1000000).'.'.$faviconFile->Extension();
            $faviconFile->move(public_path('assets/upload/favicon'), $faviconName);
            $faviconPath = 'assets/upload/favicon/'.$faviconName;
        }

        $data = [
            'name' => $request->name,
            'username' => $request->username,
            'phone' => $request->phone,
            'email' => $request->email,
            'address' => $request->address,
            'logo' => $logoPath,
            'favicon' => $faviconPath,
            'info' => $request->info,
        ];
        // dd($request->all());

        $company = Company::create($data);

        User::create([
            'company_id' => $company->id,
            'role_id' => 1,
            'role_name' => 'super_admin',
            'name' => $company->name,
            'phone' => $company->phone,
            'email' => $company->email,
            'password' => Hash::make($request->password),
            'address' => $request->address,
        ]);

        return redirect()->route('admin.company')->with('success', 'Company create successful !');

    }
}
