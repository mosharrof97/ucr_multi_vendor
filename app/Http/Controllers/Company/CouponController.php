<?php

namespace App\Http\Controllers\Company;

use App\Http\Controllers\Controller;
use App\Models\Coupon;
use Illuminate\Http\Request;
use Illuminate\Validation\Rule;

class CouponController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $coupon = Coupon::where('company_id', getLogInCompanyUser()->company_id)->get();
        return view('company.page.coupon.index',compact('coupon'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'name'=>['required',Rule::unique('coupons', 'name')->where('company_id', getLogInCompanyUser()->company_id)],
            'code'=>['required','unique:coupons,code'],
            'discount_type'=>['required','numeric'],
            'discount'=>['required','numeric'],
        ]);

        Coupon::create([
            'company_id' => getLogInCompanyUser()->company_id,
            'name' => $request->name,
            'code' => $request->code,
            'discount_type' => $request->discount_type,
            'discount' => $request->discount,
            'slug' => generateUniqueSlug(Coupon::class, $request->name),
        ]);

        return redirect()->route('company.coupon')->with('success','Coupon create successful!');
    }

    /**
     * Display the specified resource.
     */
    public function show(Coupon $coupon)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit($slug)
    {
        $coupon = Coupon::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();
        return view('company.page.coupon.edit',compact('coupon'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $slug)
    {
        $coupon = Coupon::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();

        $request->validate([
            'name' => ['required',Rule::unique('coupons', 'name')->where('company_id', getLogInCompanyUser()->company_id)->ignore($coupon->id)],
            'code' => ['required',Rule::unique('coupons', 'code')->where('company_id', getLogInCompanyUser()->company_id)->ignore($coupon->id)],
            'discount_type' => ['required', 'numeric'],
            'discount' => ['required', 'numeric'],
        ]);


         $coupon->update([
            'name' => $request->name,
            'code' => $request->code,
            'discount_type' => $request->discount_type,
            'discount' => $request->discount,
            'is_active' => $request->is_active,
        ]);

        return redirect()->route('company.coupon')->with('success','Coupon update successful!');
    }

    public function api(Request $request)
    {
       $coupon = Coupon::where('company_id', getLogInCompanyUser()->company_id)->where('is_active', true)->where('code', $request->coupon)->first();
       if($coupon){
            return response()->json([
                'coupon'=>$coupon, 
                'status' => true,
            ]);
        }
        return response()->json([
                'status' => false,
            ]);       
    }
    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Coupon $coupon)
    {
        //
    }
}
