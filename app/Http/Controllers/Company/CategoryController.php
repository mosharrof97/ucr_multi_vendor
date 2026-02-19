<?php

namespace App\Http\Controllers\Company;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use App\Models\Category;

class CategoryController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $category = Category::where('company_id', getLogInCompanyUser()->company_id)->get();

        return view('company.page.category.index',compact('category'));
    }


    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'name'=> ['required','string', Rule::unique('categories', 'name')->where('company_id', getLogInCompanyUser()->company_id)],
        ]);
        Category::create([
            'company_id'=> getLogInCompanyUser()->company_id,
            'name'=>$request->name,
            'slug' => generateUniqueSlug(Category::class, $request->name),
        ]);
        return redirect()->route('company.category')->with('success','Successfull!');
    }


    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $slug)
    {
        $category = Category::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();

        return view('company.page.category.edit',compact('category'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $slug)
    {
        $category = Category::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();

        $request->validate([
            'name' => [
        'required',
        'string',
        Rule::unique('categories', 'name')->where('company_id', getLogInCompanyUser()->company_id)
            ->ignore($category->id),],
        ]);
        $category->update(['name'=>$request->name]);
        return redirect()->route('company.category')->with('success','Successfull!');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $slug)
    {
        $category = Category::where('slug', $slug)->firstOrFail();
        $category->delete();
        return redirect()->route('company.category')->with('success','Successfull!');
    }
}
