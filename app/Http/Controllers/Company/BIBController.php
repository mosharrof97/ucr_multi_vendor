<?php

namespace App\Http\Controllers\Company;

use App\Http\Controllers\Controller;
use App\Models\Order;
use Illuminate\Http\Request;

class BIBController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        $applies = collect(); 
    
        if ($request->filled('phone')) {
            $request->validate([
                'phone' => ['required', 'regex:/^(01[3-9][0-9]{8})$/'],
            ], [
                'phone.required' => 'মোবাইল নাম্বার দিতে হবে',
                'phone.regex'    => 'সঠিক ১১ সংখ্যার মোবাইল নাম্বার লিখুন (যেমন 017xxxxxxxx)',
            ]);
    
            $applies = Order::where('is_active', true)->where('company_id', getLogInCompanyUser()->company_id)
                ->whereHas('event', function($query){
                    $query->where('is_active', true);
                })
                ->where('phone', $request->phone)
                ->where('payment_status', '2')
                ->orderBy('id','desc')
                ->get();
        }
    
        return view('frontend.page.bib.applied-bib', compact('applies'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function invoice($slug)
    {
        $order = Order::where('slug', $slug)->firstOrFail();

        return view('frontend.page.bib.applied-bib-invoice', compact('order'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $orders = Order::query()->where('company_id', getLogInCompanyUser()->company_id)
            ->whereHas('event', function($query){
                $query->where('is_active', true);
            })
            ->where('is_active', true)
            ->where('payment_status', '2')
            ->whereNull('bib')
            ->whereIn('event_id', (array) $request->event_id)
            ->orderBy('id', 'desc')
            ->get();

        foreach ($orders as $key => $order) {
            $bib = (int) $request->bib + $key;

            while (
                Order::where('is_active', true)
                    ->where('payment_status', '2')
                    ->whereIn('event_id', (array) $request->event_id)
                    ->where('bib', $bib)
                    ->exists()
            ) {
                $bib++;
            }


            $order->update([
                'bib' => $bib,
            ]);
        }

        return redirect()->route('company.order')->with('success', 'BIB assigned successfully!');
    }


    /**
     * Display the specified resource.
     */
    public function show(Bip $bip)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Bip $bip)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Bip $bip)
    {
        //
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Bip $bip)
    {
        //
    }
}
