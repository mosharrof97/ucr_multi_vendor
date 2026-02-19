<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\Setting;


class SettingController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        
       return view('admin.page.company_setup.page_title_desc');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'type'=>['required'],
            'title'=>['required'],
            'sub_title' => ['nullable'],
            'desc'=>['required'],
        ]);

        $data = [
            'type'=>$request->type,
            'title'=>$request->title,
            'sub_title'=>$request->sub_title,
            'desc'=>$request->desc,
        ];

        // dd($data);
        Setting::UpdateOrCreate(['type'=>$request->type], $data);

        return redirect()->route('admin.page_title_desc')->with('success','Successful!');
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $id)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $id)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }
}