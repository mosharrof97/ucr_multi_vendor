<?php

namespace App\Http\Controllers\Frontend;

use App\Enum\PaymentStatus;
use App\Http\Controllers\Controller;
use App\Models\Coupon;
use App\Models\Event;
use App\Models\Order;
use App\Models\Ticket;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Str;

class CheckoutController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index() {}

    public function checkout($slug)
    {
        abort_if(! session()->has('cart'), 404);

        $event = Event::where('is_active', true)
            ->where('status', 2)->where('slug', $slug)->firstOrFail();

        $cart = session('cart');

        return view('frontend.page.event.checkout', compact('event', 'cart'));
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request, $slug)
    {
        // dd($request->all());
        $event = Event::where('is_active', true)->where('status', 2)->where('slug', $slug)->first();
        $ticket = Ticket::where('slug', $request->ticket_slug)->first();
        $validate = [
            // 'event_id' => ['required'],
            'firstName' => ['required', 'string', 'max:255'],
            'lastName' => ['required', 'string', 'max:255'],
            'gender' => ['required', 'string', 'max:255'],
            'date_of_birth' => ['required', 'date'],
            'phone' => ['required', 'string', 'max:11'],
            'email' => ['required', 'email', 'max:255'],
            'address' => ['required', 'string'],
            'tshirt' => ['required', 'string', 'max:255'],
            // 'image' => ['required', 'mimes:jpeg,jpg,png,pdf,webp', 'max:512'],

            //'payment_method' => ['required', 'string', 'max:255'],
            // 'account_number' => ['required', 'numaric', 'max:11'],
            // 'transactionId' => ['required', 'string', 'max:255'],
            // 'transaction_image' => ['required', 'image'],
        ];

        // dd($request->all());

        if ($event->category_name == 'student') {
            $validate['institute'] = ['required', 'string', 'max:255'];
            $validate['studentId'] = ['required', 'mimes:jpeg,jpg,png,pdf,webp', 'max:512'];
        } elseif ($event->category_name == 'female') {
            $validate['nid'] = ['required', 'string'];
            $validate['uploadNID'] = ['required', 'mimes:jpeg,jpg,png,pdf,webp', 'max:512'];
        }

        $request->validate($validate);

        // dd($request->all());

        // $imagePath="";
        // if($request->hasFile('image')){
        //   $file = $request->file('image');
        //   $imageName = 'profile-'.time().'-'.rand(100000000,1000000000000).'.'.$file->extension();
        //   $imagePath = 'assets/upload/checkout/profile/'.$imageName;
        //   $file->move(public_path('assets/upload/checkout/profile/'),$imageName);
        // }

        $studentIdPath = '';
        if ($request->hasFile('studentId')) {
            $file = $request->file('studentId');
            $studentId = 'studentId-'.time().'-'.rand(100000000, 1000000000000).'.'.$file->extension();
            $studentIdPath = 'assets/upload/checkout/studentId/'.$studentId;
            $file->move(public_path('assets/upload/checkout/studentId/'), $studentId);
        }

        $uploadNIDPath = '';
        if ($request->hasFile('uploadNID')) {
            $file = $request->file('uploadNID');
            $uploadNID = 'uploadNID-'.time().'-'.rand(100000000, 1000000000000).'.'.$file->extension();
            $uploadNIDPath = 'assets/upload/checkout/uploadNID/'.$uploadNID;
            $file->move(public_path('assets/upload/checkout/uploadNID/'), $uploadNID);
        }

        do {
            $invoice = 'INV-'.time().Str::random(8);
        } while (Order::where('invoice', $invoice)->exists());

        $coupon = Coupon::where('company_id', $event->company_id)->where('code', $request->coupon)->first();
        $couponDiscount = 0;
        $ticketPrice = $ticket->price - $ticket->discount;
        if ($coupon) {

            if ($coupon->discount_type == '1') {
                $couponDiscount = ($ticketPrice / 100) * $coupon->discount;
            } else {
                $couponDiscount = $coupon->discount;
            }

            // if ($couponDiscount > $ticketPrice) {
            //     $couponDiscount = $ticketPrice;
            // }
        }

        // dd($request->all());
        $data = [
            'company_id' => $event->company_id,
            'event_id' => $event->id,
            'ticket_id' => $ticket->id,
            'coupon_id' => $coupon->id ?? null,
            'invoice' => $invoice,
            'firstName' => $request->firstName,
            'lastName' => $request->lastName,
            'gender' => $request->gender,
            'date_of_birth' => $request->date_of_birth,
            'nid' => $request->nid,
            'phone' => $request->phone,
            'email' => $request->email,
            'address' => $request->address,
            'tshirt' => $request->tshirt,
            'institute' => $request->institute,
            // 'image' => $imagePath,
            'studentId' => $studentIdPath,
            'uploadNID' => $uploadNIDPath,

            'price' => $ticket->price,
            'discount' => $ticket->discount,
            'coupon' => $couponDiscount,
            'amount' => $ticketPrice - $couponDiscount,
            'invoice' => generateUniqueSlug(Order::class, 'trnx_'),
            'slug' => generateUniqueSlug(Order::class, $request->firstName),
        ];

        $order = Order::create($data);

        

        // return redirect()->route('payment', $order->slug)->with('success', 'Successful!');
        // return redirect()->route('ssl.pay')->with('success', 'Successful!');
        // return redirect()->route('ssl.pay', $order->slug);
        $sslPayUrl = route('ssl.pay', $order->slug);

        return response()->view('frontend.page.event.ssl_redirect', compact('order', 'sslPayUrl'));
    }

    // public function store(Request $request, $slug)
    // {
    //     $event = Event::where('is_active', true)->where('status', 2)->where('slug', $slug)->firstOrFail();
    //     $ticket = Ticket::where('slug', $request->ticket_slug)->firstOrFail();

    //     // Validation
    //     $validate = [
    //         'firstName' => ['required','string','max:255'],
    //         'lastName' => ['required','string','max:255'],
    //         'gender' => ['required','string','max:255'],
    //         'date_of_birth' => ['required','date'],
    //         'phone' => ['required','string','max:11'],
    //         'email' => ['required','email','max:255'],
    //         'address' => ['required','string'],
    //         'tshirt' => ['required','string','max:255'],
    //         'payment_method' => ['required','string','max:255'],
    //     ];

    //     if ($event->category_name == 'student') {
    //         $validate['institute'] = ['required','string','max:255'];
    //         $validate['studentId'] = ['required','mimes:jpeg,jpg,png,pdf,webp','max:512'];
    //     } elseif ($event->category_name == 'female') {
    //         $validate['nid'] = ['required','string'];
    //         $validate['uploadNID'] = ['required','mimes:jpeg,jpg,png,pdf,webp','max:512'];
    //     }

    //     $request->validate($validate);

    //     // File Uploads
    //     $studentIdPath = '';
    //     if ($request->hasFile('studentId')) {
    //         $file = $request->file('studentId');
    //         $name = 'studentId-'.time().rand(100000,999999).'.'.$file->extension();
    //         $studentIdPath = 'assets/upload/checkout/studentId/'.$name;
    //         $file->move(public_path('assets/upload/checkout/studentId/'), $name);
    //     }

    //     $uploadNIDPath = '';
    //     if ($request->hasFile('uploadNID')) {
    //         $file = $request->file('uploadNID');
    //         $name = 'uploadNID-'.time().rand(100000,999999).'.'.$file->extension();
    //         $uploadNIDPath = 'assets/upload/checkout/uploadNID/'.$name;
    //         $file->move(public_path('assets/upload/checkout/uploadNID/'), $name);
    //     }

    //     // Unique Invoice
    //     do {
    //         $invoice = 'INV-'.time().Str::random(8);
    //     } while (Order::where('invoice', $invoice)->exists());

    //     $coupon = Coupon::where('company_id', $event->company_id)
    //         ->where('code', $request->coupon)->first();

    //     $order = Order::create([
    //         'company_id' => $event->company_id,
    //         'event_id' => $event->id,
    //         'ticket_id' => $ticket->id,
    //         'coupon_id' => $coupon->id ?? null,
    //         'invoice' => $invoice,
    //         'firstName' => $request->firstName,
    //         'lastName' => $request->lastName,
    //         'gender' => $request->gender,
    //         'date_of_birth' => $request->date_of_birth,
    //         'nid' => $request->nid,
    //         'phone' => $request->phone,
    //         'email' => $request->email,
    //         'address' => $request->address,
    //         'tshirt' => $request->tshirt,
    //         'institute' => $request->institute,
    //         'studentId' => $studentIdPath,
    //         'uploadNID' => $uploadNIDPath,
    //         'amount' => $request->amount,
    //         'payment_method' => $request->payment_method,
    //         'slug' => generateUniqueSlug(Order::class, $request->firstName),
    //     ]);

    //     // 🔴 Redirect to SSLCommerz Payment
    //     return redirect()->route('ssl.pay', $order->slug);
    // }

    /**
     * Display the specified resource.
     */
    public function payment(string $slug)
    {
        $order = Order::where('slug', $slug)->first();

        return view('frontend.page.event.payment_form', compact('order'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function paymentStore(Request $request, string $slug)
    {
        $request->validate([
            'account_number' => ['required', 'numeric', 'max_digits:11'],
            'transactionId' => ['required', 'string'],
            'transaction_image' => ['nullable', 'image'],
        ]);

        $paymentPath = '';
        if ($request->hasFile('transaction_image')) {
            $file = $request->file('transaction_image');
            $payment = 'payment-'.time().'-'.rand(100000000, 1000000000000).'.'.$file->extension();
            $paymentPath = 'assets/upload/checkout/payment/'.$payment;
            $file->move(public_path('assets/upload/checkout/payment/'), $payment);
        }

        $data = [
            'account_number' => $request->account_number,
            'transactionId' => $request->transactionId,
            'transaction_image' => $paymentPath,
            'status' => '1',
            'payment_status' => PaymentStatus::PENDING->value,
        ];

        $order = Order::where('slug', $slug)->first();

        $order->update($data);

        $pdf = Pdf::loadView('frontend.page.event.invoice_download', ['order' => $order])->output();

        // Mail::send('frontend.page.invoice_download', ['order' => $order], function ($message) use ($data, $order, $pdf) {
        //     $message->to($order->email)->subject('Velociti Event')->attachData($pdf, "invoice_{$order->invoice}.pdf", [
        //             'mime' => 'application/pdf',
        //         ]);
        //     });

        return redirect()->route('invoice', $slug)->with('success', 'Successful!');
    }

    /**
     * Update the specified resource in storage.
     */
    public function invoice($slug)
    {
        $order = Order::where('slug', $slug)->first();

        return view('frontend.page.event.invoice', compact('order'));
    }

    public function invoiceDownload($slug)
    {
        $order = Order::where('slug', $slug)->first();

        // Generate the PDF
        $pdf = Pdf::loadView('frontend.page.event.invoice_download', compact('order'));

        // Return the PDF download response
        // return $pdf->download("invoice_{$id}.pdf");

        return $pdf->stream("invoice_{$order->invoice}.pdf");
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $id)
    {
        //
    }
}
