<?php

namespace App\Http\Controllers\Company;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Spatie\Permission\Models\Role;
use Spatie\Permission\Models\Permission;

class RoleController extends Controller
{
    public function list()
    {
        $roles = Role::all();

        return view('company.page.role_permission.role-list', compact('roles'));
    }

    public function create()
    {

        return view('company.page.role_permission.role');
    }

    public function store(Request $request)
    {

        $request->validate([
            'name' => ['required', 'string', 'max:255'],
        ]);

        Role::create([
            'name' =>$request->name,
            'guard_name' =>'company',
        ]);

        return redirect()->route('company.user.role.list');
    }

    public function permissionCreate()
    {

        return view('company.page.role_permission.role');
    }

    public function permissionStore(Request $request)
    {

        $request->validate([
            'name' => ['required', 'string', 'max:255'],
        ]);

        Role::create([
            'name' =>$request->name,
        ]);

        return redirect()->route('company.user.role.list');
    }   
}
