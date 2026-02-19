<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Order;
use App\Models\Payment;
use App\Models\PaymentInfo;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Http;
use Illuminate\Support\Facades\Log;

class SslCommerzController extends Controller
{
    protected $store_id = "ultracamprunners0live";
    protected $store_pass = "65F9660EABBD495982";

    /*
    |--------------------------------------------------------------------------
    | 1️⃣ Initiate Payment
    |--------------------------------------------------------------------------
    */

    public function initiate($slug)
    {
        $order = Order::where('slug', $slug)->firstOrFail();

        if ($order->payment_status == '2') {
            return redirect()->route('home')->with('success', 'Already Paid!');
        }

        $trnx_id = $order->invoice;

        $payload = [
            'store_id'      => $this->store_id,
            'store_passwd'  => $this->store_pass,
            'total_amount'  => $order->amount,
            'currency'      => 'BDT',
            'tran_id'       => $trnx_id,

            'success_url'   => route('ssl.success'),
            'fail_url'      => route('ssl.fail'),
            'cancel_url'    => route('ssl.cancel'),
            'ipn_url'       => route('ssl.ipn'),

            'product_name'      => 'Event Registration',
            'product_category'  => 'Event',
            'product_profile'   => 'general',
            'shipping_method'   => 'NO',
            'num_of_item'       => 1,

            'cus_name'  => $order->firstName.' '.$order->lastName,
            'cus_email' => $order->email,
            'cus_phone' => $order->phone,
            'cus_add1'  => $order->address,
            'cus_city'  => 'Dhaka',
            'cus_country'=> 'Bangladesh',
        ];

        $response = Http::asForm()->post(
            'https://securepay.sslcommerz.com/gwprocess/v4/api.php',
            $payload
        );

        $data = $response->json();

        if (!empty($data['GatewayPageURL'])) {

            Payment::create([
                'company_id' => $order->company_id,
                'event_id'   => $order->event_id,
                'ticket_id'  => $order->ticket_id,
                'order_id'   => $order->id,
                'trnx_id'    => $trnx_id,
                'amount'     => $order->amount,
                'currency'   => 'BDT',
                'status'     => '0',
                'payload'    => $data,
                'slug'       => generateUniqueSlug(Payment::class, 'payment_'),
            ]);

            return redirect()->away($data['GatewayPageURL']);
        }

        return back()->with('error', 'SSLCommerz Session Failed!');
    }

    /*
    |--------------------------------------------------------------------------
    | 2️⃣ Check Transaction Status
    |--------------------------------------------------------------------------
    */

    public function checkStatus($val_id)
    {
        $response = Http::asForm()->post(
            'https://securepay.sslcommerz.com/validator/api/validationserverAPI.php',
            [
                'val_id'        => $val_id,
                'store_id'      => $this->store_id,
                'store_passwd'  => $this->store_pass,
                'v'             => 1,
                'format'        => 'json',
            ]
        );

        return $response->json();
    }

    /*
    |--------------------------------------------------------------------------
    | 3️⃣ Success Callback
    |--------------------------------------------------------------------------
    */

    public function success(Request $request)
    {
        $val_id = $request->val_id;
        $tran_id = $request->tran_id;

        $verify = $this->checkStatus($val_id);

        $payment = Payment::where('trnx_id', $tran_id)->first();
        $event = Event::find($payment->event_id);
        $order = Order::find($payment->order_id);

        if (!$payment) {
            return redirect()->route('cart',$event->slug)->with('error','Payment record not found!');
        }

        if (in_array($verify['status'], ['VALID','VALIDATED'])) {

            $payment->update([
                'status'  => '2',
                'payload' => $verify
            ]);

            $payment->order->update(['payment_status'=>'2']);

            $this->savePaymentInfo($payment, $verify);

            return redirect()->route('invoice',$payment->order->slug)->with('success','Payment Successful!');
        }

        return redirect()->route('cart',$event->slug)->with('error','Payment verification failed!');
    }

    /*
    |--------------------------------------------------------------------------
    | 4️⃣ Fail Callback
    |--------------------------------------------------------------------------
    */

    public function fail(Request $request)
    {
        $tran_id = $request->tran_id;

        $payment = Payment::where('trnx_id', $tran_id)->first();

        if ($payment) {
            $payment->update(['status'=>'3']);
            $payment->order->update(['status'=>'failed']);
        }

        return redirect()->route('cart',$payment->event->slug)->with('error','Payment Failed!');
    }

    /*
    |--------------------------------------------------------------------------
    | 5️⃣ Cancel Callback
    |--------------------------------------------------------------------------
    */

    public function cancel(Request $request)
    {
        // dd($request->all());
        $tran_id = $request->tran_id;

        $payment = Payment::where('trnx_id', $tran_id)->first();

        if ($payment) {
            $payment->update(['status'=>'1']);
            $payment->order->update(['status'=>'cancelled']);
        }

        return redirect()->route('cart',$payment->event->slug)->with('error','Payment Cancelled!');
    }

    /*
    |--------------------------------------------------------------------------
    | 6️⃣ IPN (Server to Server)
    |--------------------------------------------------------------------------
    */

    public function ipn(Request $request)
    {
        Log::info("SSL IPN", $request->all());

        $val_id = $request->val_id;
        $tran_id = $request->tran_id;

        $verify = $this->checkStatus($val_id);

        $payment = Payment::where('trnx_id', $tran_id)->first();

        if ($payment && in_array($verify['status'], ['VALID','VALIDATED'])) {
            $payment->update(['status'=>'2']);
            $payment->order->update(['payment_status'=>'2']);
        }

        return response("IPN Received",200);
    }

    /*
    |--------------------------------------------------------------------------
    | Save Payment Info
    |--------------------------------------------------------------------------
    */

    private function savePaymentInfo($payment, $verify)
    {
        PaymentInfo::create([
            'payment_id'    => $payment->id,
            'mer_trnx_id'   => $verify['tran_id'] ?? null,
            'ekpay_trnx_id' => $verify['bank_tran_id'] ?? null,
            'amount'        => $verify['amount'] ?? 0,
            'status'        => $verify['status'] ?? null,
            'message'       => $verify['status'] ?? null,
            'cust_name'     => $verify['cus_name'] ?? null,
            'cust_email'    => $verify['cus_email'] ?? null,
            'pi_type'       => $verify['card_type'] ?? null,
            'pi_gateway'    => $verify['card_issuer'] ?? null,
            'pay_timestamp' => now(),
            'raw'           => $verify,
            'slug'          => generateUniqueSlug(PaymentInfo::class, $verify['tran_id']),
        ]);
    }
}
