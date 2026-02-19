<?php

namespace App\Http\Controllers\Company;

use App\Http\Controllers\Controller;
use App\Imports\OrdersImport;
use App\Models\Event;
use App\Models\Order;
use Barryvdh\DomPDF\Facade\Pdf;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;
use Maatwebsite\Excel\Facades\Excel;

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
            ->when($request->filled('event_id'), function ($query) use ($request) {
                $query->whereIn('event_id', (array) $request->event_id);
            })
            ->when($request->filled('tshirt'), function ($query) use ($request) {
                $query->where('tshirt', $request->tshirt);
            })
            ->orderBy('id', 'desc')
            ->get();

        $events = Event::where('is_active', true)->where('company_id', getLogInCompanyUser()->company_id)->orderBy('id', 'desc')->get();

        return view('company.page.order.index', compact('orders', 'events'));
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
        $order = Order::where('slug', $slug)->firstOrFail();

        if ($order->is_seen == false) {
            $order->update(['is_seen' => true]);
        }
        // $order->is_seen = true;
        // $order->save();

        return redirect()->route('admin.order.show', $order->slug)->with('success', 'Successful!');
    }

    /**
     * Display the specified resource.
     */
    public function show(string $slug)
    {
        $order = Order::where('slug', $slug)->firstOrFail();

        return view('company.page.order.show', compact('order'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $slug)
    {
        $order = Order::where('slug', $slug)->firstOrFail();

        return view('company.page.order.edit', compact('order'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $slug)
    {
        // dd($request->all());
        $order = Order::where('slug', $slug)->firstOrFail();
        $order->update([
            'payment_status' => $request->payment_status,
            'is_active' => $request->is_active,
        ]);

        return redirect()->route('admin.order.show', $order->slug)->with('success', 'Update Successful!');
    }

    public function complete(Request $request, string $slug)
    {
        // dd($request->all());
        $order = Order::where('slug', $slug)->firstOrFail();
        $event = Event::findOrFail($order->event_id);

        $order->update([
            'payment_status' => '2',
            // 'is_active' => $request->is_active,
        ]);

        $pdf = Pdf::loadView('frontend.page.payment_complete_invoice', ['order' => $order])->output();

        Mail::send('frontend.page.payment_complete_invoice', ['order' => $order], function ($message) use ($order, $pdf) {
            $message->to($order->email)->subject('Velociti Event Payment completed')->attachData($pdf, "invoice_{$order->invoice}.pdf", [
                'mime' => 'application/pdf',
            ]);
        });

        return redirect()->route('admin.order', $order->slug)->with('success', 'Update Successful!');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function delete(string $slug)
    {
        $order = Order::where('slug', $slug)->firstOrFail();

        $order->delete();

        return redirect()->route('admin.order')->with('success', 'Delete Successful!');
    }

    public function destroy(Request $request)
    {
        $slugs = $request->input('ids');

        if (! empty($ids)) {
            Order::whereIn('slug', $slugs)->delete();

            return redirect()->route('admin.order')->with('success', 'Delete Successful!');
        }

        return redirect()->route('admin.order')->with('error', 'Delete Successful!');

    }

    public function import(Request $request)
    {
        $request->validate([
            'file' => 'required|file|mimes:xlsx,xls,csv,txt|mimetypes:application/vnd.ms-excel,application/vnd.openxmlformats-officedocument.spreadsheetml.sheet,text/csv,text/plain',
        ]);

        Excel::import(new OrdersImport, $request->file('file'));

        return back()->with('success', 'Orders Imported Successfully!');
    }
}
