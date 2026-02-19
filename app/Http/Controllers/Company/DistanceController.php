<?php

namespace App\Http\Controllers\Company;

use App\Models\Distance;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;
use App\Http\Controllers\Controller;

class DistanceController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $distance = Distance::where('company_id', getLogInCompanyUser()->company_id)->get();

        return view('company.page.distance.index', compact('distance'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'title' => ['required', 'string', Rule::unique('distances', 'title_key')->where('company_id', getLogInCompanyUser()->company_id)],
            
            'km' => ['required', 'numeric', 'regex:/^\d+(\.\d{1})?$/']
        ]);

        $titleKey = strtolower(preg_replace('/\s+/', '', $request->title));

        Distance::create([
            'company_id' => getLogInCompanyUser()->company_id,
            'title' => $request->title,
            'title_key' => $titleKey,
            'km' => $request->km,
            'slug' => generateUniqueSlug(Distance::class, $request->name),
        ]);

        return redirect()->route('company.distance')->with('success', 'Successfull!');
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $slug)
    {
        $distance = Distance::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();

        return view('company.page.distance.edit', compact('distance'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $slug)
    {
        $distance = Distance::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();

        $request->validate([
            'title' => ['required', 'string', Rule::unique('distances', 'title_key')->where('company_id', getLogInCompanyUser()->company_id)
                ->ignore($distance->id), ],
            'km' => ['required', 'numeric', 'regex:/^\d+(\.\d{1})?$/']
        ]);

        $titleKey = strtolower(preg_replace('/\s+/', '', $request->title));

        $distance->update([
            'title' => $request->title,
            'title_key' => $titleKey,
            'km' => $request->km,
        ]);

        return redirect()->route('company.distance')->with('success', 'Successfull!');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $slug)
    {
        $distance = Distance::where('slug', $slug)->firstOrFail();
        $distance->delete();

        return redirect()->route('company.distance')->with('success', 'Successfull!');
    }
}
