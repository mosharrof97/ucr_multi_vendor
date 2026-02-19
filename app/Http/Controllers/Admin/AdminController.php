<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Company;

class AdminController extends Controller
{
    public function list()
    {
        $clients = Company::all();

        // dd($clients);
        return view('admin.page.dashboard', compact('clients'));
    }

    public function create() {}
}
