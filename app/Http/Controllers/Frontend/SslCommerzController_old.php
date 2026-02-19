<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\Payment;
use App\Models\PaymentInfo;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;

class SslCommerzController extends Controller
{
    // Payment POST endpoint
    public function pay(Request $request, $slug)
    {
        $data = $request->all(); // All POST data from redirect
        // dd($data);
        $order = Order::where('slug', $slug)->first();
        // dd($data, $order);
        // For live environment, call SSLCommerz Transaction Session API
        $response = Http::asForm()->post('https://securepay.sslcommerz.com/gwprocess/v4/api.php', [
            'store_id' => 'ultracamprunners0live',
            'store_passwd' => '65F9660EABBD495982',
            'total_amount' => 10,//$order->amount,
            'currency' => 'BDT',
            'tran_id' => $request->tran_id,
            'success_url' => route('ssl.success', $order->slug),
            'fail_url' => route('ssl.fail', $order->slug),
            'cancel_url' => route('ssl.cancel', $order->slug),
            'cus_name' => $order->firstName.' '.$order->lastName,
            'cus_email' => $order->email,
            'cus_phone' => $order->phone,
            'cus_add1' => $order->address,
        ]);

        $result = $response->json();
        
        if (isset($result['GatewayPageURL'])) {
            return redirect()->away($result['GatewayPageURL']);
        }

        return redirect()->route('home')->with('error', 'SSLCommerz gateway error!');
    }

    public function success(Request $request, Order $order)
    {
        dd($order);
        // Validate payment with SSLCommerz Validation API
        $response = Http::asForm()->post('https://securepay.sslcommerz.com/validator/api/validationserverAPI.php', [
            'val_id' => $request->val_id,
            'store_id' => 'ultracxdfampwrfdfbcs0live',
            'store_passwd' => '65F9660EA59gtr82',
            'v' => 1,
            'format' => 'json',
        ]);

        $res = $response->json();

        if ($res['status'] == 'VALID' || $res['status'] == 'VALIDATED') {
            $order->update(['status' => 'paid']);

            return redirect()->route('home')->with('success', 'Payment Successful!');
        }

        $order->update(['status' => 'failed']);

        return redirect()->route('home')->with('error', 'Payment failed!');
    }

    public function fail(Request $request, Order $order)
    {
        dd($order);
        $order->update(['status' => 'failed']);

        return redirect()->route('home')->with('error', 'Payment failed!');
    }

    public function cancel(Request $request, Order $order)
    {
        dd($order);
        $order->update(['status' => 'cancelled']);

        return redirect()->route('home')->with('error', 'Payment cancelled!');
    }

    public function ipn(Request $request)
    {
        $order = Order::where('invoice', $request->tran_id)->first();
        if (! $order) {
            return response('Order not found', 404);
        }

        // Validate IPN
        $response = Http::asForm()->post('https://securepay.sslcommerz.com/validator/api/validationserverAPI.php', [
            'val_id' => $request->val_id,
            'store_id' => 'ultracxdfampwrfdfbcs0live',
            'store_passwd' => '65F9660EA59gtr82',
            'v' => 1,
            'format' => 'json',
        ]);

        $res = $response->json();

        if ($res['status'] == 'VALID' || $res['status'] == 'VALIDATED') {
            $order->update(['status' => 'paid']);
        } else {
            $order->update(['status' => 'failed']);
        }

        return response('IPN received', 200);
    }
}
