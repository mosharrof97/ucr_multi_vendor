<?php

namespace App\Http\Controllers\Company;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;
use Barryvdh\DomPDF\Facade\Pdf;
use Barryvdh\Snappy\Facades\SnappyPdf;
use Illuminate\Support\Str;
use App\Models\Order;
use App\Models\Event;
use App\Enum\PaymentStatus;


class OrderController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index(Request $request)
    {
        $orders = Order::query()->where('company_id', getLogInCompanyUser()->company_id)
            ->when($request->filled('is_active'), function ($query) use ($request) {
                $query->where('is_active', $request->is_active);
            })
            ->when($request->filled('payment_status'), function ($query) use ($request) {
                $query->where('payment_status', $request->payment_status);
            })
            ->orderBy('id', 'desc')
            ->get();
    
        return view('company.page.order.index', compact('orders'));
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
    public function seen($slug)
    {
        $order = Order::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();

        if( $order->is_seen == false){
            $order->update(['is_seen' => true]);
        }
        // $order->is_seen = true;
        // $order->save();
        
        return redirect()->route('company.order.show',$order->slug)->with('success', 'Successful!');
    }

    /**
     * Display the specified resource.
     */
    public function show(string $slug)
    {
        $order = Order::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();

        return view('company.page.order.show', compact('order'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $slug)
    {
        $order = Order::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();
        return view('company.page.order.edit',compact('order'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $slug)
    {
        // dd($request->all());
        $order = Order::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();
        $order->update([
            'payment_status' => $request->payment_status,
            'is_active' => $request->is_active,
        ]);

        return redirect()->route('company.order.show',$order->slug)->with('success','Update Successful!');
    }


    public function complete(Request $request, string $slug)
    {
        // dd($request->all());
        $order = Order::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();
        $event = Event::findOrFail($order->event_id);
        
        $order->update([
            'payment_status' => '2',
            //'is_active' => $request->is_active,
        ]);
        
        $pdf = Pdf::loadView('frontend.page.payment.payment_complete_invoice', ['order' => $order])->output();

        Mail::send('frontend.page.payment.payment_complete_invoice', ['order' => $order], function ($message) use ($order, $pdf) {
            $message->to($order->email)->subject('Velociti Event Payment completed')->attachData($pdf, "invoice_{$order->invoice}.pdf", [
                    'mime' => 'application/pdf',
                ]);
            });
        
        

        return redirect()->route('company.order',$order->slug)->with('success','Update Successful!');
    }
    
    /**
     * Remove the specified resource from storage.
     */
    public function delete(string $slug)
    {
        $order = Order::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();

        $order->delete();
        return redirect()->route('company.order')->with('success','Delete Successful!');
    }
    
    public function destroy(Request $request)
    {
        $slugs = $request->input('ids');

        if (!empty($ids)) {
            Order::where('company_id', getLogInCompanyUser()->company_id)->whereIn('slug', $slugs)->delete();
            return redirect()->route('company.order')->with('success','Delete Successful!');
        }
    
        return redirect()->route('company.order')->with('error','Delete Successful!');
        
    }
}
