<?php

namespace App\Http\Controllers\Frontend;

use App\Http\Controllers\Controller;
use App\Models\Event;
use App\Models\Ticket;
use Illuminate\Http\Request;

class CartController extends Controller
{
    public function index($slug)
    {

        // $event = Event::with([ 'ticket.category', 'ticket.distance' ]) ->where('slug', $slug)
        //     ->where('status', 2)->firstOrFail();
        // return view('frontend.page.event.card',compact('event'));

        $event = Event::where('slug', $slug)
            ->where('is_active', true)
            ->with(['ticket.category', 'ticket.distance'])
            ->firstOrFail();

        return view('frontend.page.event.event-product', compact('event'));
    }

    public function add(Request $request)
    {
        $event = Event::where('slug', $request->event_slug)->where('is_active', true)->firstOrFail();

        $ticket = Ticket::with(['event','category','distance'])
            ->findOrFail($request->ticket_id);

        session([
            'cart' => [
                'event_id' => $ticket->event_id,
                'event_slug' => $ticket->event->slug,
                'ticket_id' => $ticket->id,
                'ticket_slug' => $ticket->slug,
                'event_name' => $ticket->event->name,
                'category' => $ticket->category->name,
                'distance' => $ticket->distance->title,
                'price' => $ticket->price,
                'discount' => $ticket->discount,
                'total' => $ticket->price - $ticket->discount,
            ]
        ]);

        return redirect()->route('checkout',$event->slug);
    }
}
