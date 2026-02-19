<?php

namespace App\Http\Controllers\Company;

use App\Models\Event;
use App\Models\Ticket;
use App\Models\Category;
use App\Models\Distance;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

class TicketController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index($slug)
    {
        $event = Event::where('slug', $slug)->first();
        $ticket = Ticket::where('event_id', $event->id)->get();
        $category = Category::where('company_id', getLogInCompanyUser()->company_id)
            ->where('is_active', true)->get();

        $distances = Distance::where('company_id', getLogInCompanyUser()->company_id)
            ->where('is_active', true)->get();

        return view('company.page.ticket.index', compact('event', 'ticket','category','distances'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {

    }

    /**
     * Update the specified resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'category_id' => ['required', 'exists:categories,id'],
            'distance_id' => ['required', 'exists:distances,id'],
            'price' => ['required', 'numeric', 'min:0'],
            'discount' => ['nullable', 'numeric', 'min:0'],
        ]);

        $event = Event::where('slug', $request->slug)->first();
        
        Ticket::create([
            'company_id' => getLogInCompanyUser()->company_id,
            'event_id' => $event->id,
            'category_id' => $request->category_id,
            'distance_id' => $request->distance_id,
            'price' => $request->price,
            'discount' => $request->discount ?? 0.00,
        ]);

        return redirect()->route('company.ticket',$event->slug)->with('success', 'Ticket create successful!');
    }

    /**
     * Display the specified resource.
     */
    public function show(Ticket $ticket)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit($slug)
    {
        $ticket = Ticket::where('company_id', getLogInCompanyUser()->company_id)
            ->where('slug', $slug)->first();

        $category = Category::where('company_id', getLogInCompanyUser()->company_id)
            ->where('is_active', true)->get();

        $distances = Distance::where('company_id', getLogInCompanyUser()->company_id)
            ->where('is_active', true)->get();

        return view('company.page.ticket.edit', compact('ticket', 'category', 'distances'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $slug)
    {
        $request->validate([
            'category_id' => ['required', 'exists:categories,id'],
            'distance_id' => ['required', 'exists:distances,id'],
            'price' => ['required', 'numeric', 'min:0'],
            'discount' => ['nullable', 'numeric', 'min:0'],
        ]);
        $ticket = Ticket::where('company_id', getLogInCompanyUser()->company_id)
            ->where('slug', $slug)->first();
        $data = [
            'category_id' => $request->category_id,
            'distance_id' => $request->distance_id,
            'price' => $request->price,
            'discount' => $request->discount ?? 0.00,
        ];

        $ticket->update($data);

        return redirect()->route('company.ticket',$ticket->event->slug)->with('success', 'Ticket update successful!');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy($slug)
    {
        $ticket = Ticket::where('company_id', getLogInCompanyUser()->company_id)
            ->where('slug', $slug)->first();
        $eventSlug = $ticket->event->slug;
        $ticket->delete();

        return redirect()->route('company.ticket', $eventSlug)->with('success', 'Ticket delete successful!');
    }
}
