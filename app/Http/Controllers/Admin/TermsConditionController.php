<?php

namespace App\Http\Controllers;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\Models\TermsCondition;
use App\Models\Banner;

class TermsConditionController extends Controller
{
    public function index(){
        $banner = Banner::where('is_active', true)->first();
        $termsCondition = TermsCondition::first();
        return view('frontend.page.terms_condition.terms_condition',compact('termsCondition','banner'));
    }

    public function create(){
        $termsCondition = TermsCondition::first();
        return view('admin.page.terms_condition.index',compact('termsCondition'));
    }

    public function store( Request $request){
        $request->validate([
            'title' => ['required','string'],
            'desc' => ['required','string'],
        ]);

        $data = [
            'title'=>$request->title,
            'desc'=>$request->desc,
        ];

        TermsCondition::updateOrCreate(['id'=>$request->termsCondition_id],$data );

        return redirect()->route('admin.terms_condition')->with('success', 'Successful!');
    }


}
