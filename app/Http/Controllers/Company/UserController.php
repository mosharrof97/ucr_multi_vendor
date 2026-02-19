<?php

namespace App\Http\Controllers\Company;

use App\Http\Controllers\Controller;
use App\Models\District;
use App\Models\Role;
// use Spatie\Permission\Models\Role;
use App\Models\User;
use DB;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rule;
use Illuminate\Validation\Rules;
use Illuminate\View\View;

class UserController extends Controller
{
    public function list()
    {
        $users = DB::table('users')->where('company_id', getLogInCompanyUser()->company_id)->get();

        return view('company.page.user.list', compact('users'));
    }

    /**
     * Display the registration view.
     */
    public function create(): View
    {
        $districts = District::all();
        $roles = Role::all()->skip(1);

        return view('company.page.user.create', compact(['districts', 'roles']));
    }

    public function store(Request $request): RedirectResponse
    {
        $validData = [
            'name' => ['required', 'string', 'max:255'],
            'phone' => ['required', 'max:15', 'unique:'.User::class],
            'email' => ['required', 'string', 'lowercase', 'email', 'max:255', 'unique:'.User::class],
            'district' => ['required', 'string', 'max:255'],
            'password' => ['required', 'confirmed', Rules\Password::defaults()],
            'status' => ['required', 'string'],
        ];

        if ($request->hasFile('image')) {
            $validData['image'] = ['required', 'image', 'mimes:jpg,jpeg', 'max:200', 'dimensions:max_width=400,max_height=400'];
        }
        $request->validate($validData);

        $imageNamePath = '';
        if ($request->hasFile('image')) {
            $file = $request->file('image');
            $imageName = $request->name.time().'-'.rand(100000, 10000000).'.'.$file->extension();
            $file->move(public_path('assets/upload/user/'), $imageName);

            $imageNamePath = 'assets/upload/user/'.$imageName;
        }

        $role = Role::find($request->role_id);
        // dd($request->role_id);
        $user = User::create([
            'company_id' => getLogInCompanyUser()->company_id,
            'name' => $request->name,
            'role_id' => $request->role_id,
            'role_name' => $role->name,
            'phone' => $request->phone,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'address' => $request->address,
            'district' => $request->district,
            'status' => $request->status,
            'image' => $imageNamePath,
        ]);

        return redirect()->route('company.user.list')->with('success', 'User create successful!');
    }

    public function edit($id): View
    {
        $districts = District::all();
        $roles = Role::all()->skip(1);
        $user = User::find($id);

        return view('company.page.user.update', compact(['user', 'districts', 'roles']));
    }

    public function update(Request $request, $id): RedirectResponse
    {
        $validData = [
            'name' => ['required', 'string', 'max:255'],
            'phone' => ['required', 'max:15', Rule::unique('users')->ignore($id)],
            'email' => ['required', 'string', 'lowercase', 'email', 'max:255', Rule::unique('users')->ignore($id)],
            'district' => ['required', 'string', 'max:255'],
            'status' => ['required', 'string'],
        ];

        if ($request->hasFile('image')) {
            $validData['image'] = ['required', 'image', 'mimes:jpg,jpeg', 'max:200', 'dimensions:max_width=400,max_height=400'];
        }
        $request->validate($validData);

        $imageNamePath = '';
        if ($request->hasFile('image')) {

            $oldImagePath = public_path($request->old_image);
            if (file_exists($oldImagePath) && is_file($oldImagePath)) {
                unlink($oldImagePath);
            }
            $file = $request->file('image');
            $imageName = $request->name.time().'-'.rand(100000, 10000000).'.'.$file->extension();
            $file->move(public_path('assets/upload/user/'), $imageName);

            $imageNamePath = 'assets/upload/user/'.$imageName;

        } else {
            $imageNamePath = $request->old_image;
        }

        $role = Role::find($request->role_id);
        $user = User::find($id);
        // dd($request->role_id);
        $user->update([
            'name' => $request->name,
            'role_id' => $request->role_id,
            'role_name' => $role->name,
            'phone' => $request->phone,
            'email' => $request->email,
            'address' => $request->address,
            'district' => $request->district,
            'status' => $request->status,
            'image' => $imageNamePath,
        ]);

        return redirect()->route('company.user.list')->with('success', 'User update successful!');
    }
}
