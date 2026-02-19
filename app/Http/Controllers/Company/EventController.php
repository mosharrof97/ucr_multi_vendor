<?php

namespace App\Http\Controllers\Company;

use App\Models\Event;
use App\Models\Ticket;
use App\Models\Category;
use App\Models\Distance;
use Illuminate\Support\Str;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;
use App\Http\Controllers\Controller;

class EventController extends Controller
{
    public function list()
    {
        $events = Event::where('company_id', getLogInCompanyUser()->company_id)->get();

        return view('company.page.event.index', compact('events'));
    }

    public function index()
    {
        $category = Category::where('company_id', getLogInCompanyUser()->company_id)->where('is_active', true)->get();
        $distances = Distance::where('company_id', getLogInCompanyUser()->company_id)->where('is_active', true)->get();

        return view('company.page.event.create', compact(['category', 'distances']));
    }

    public function store(Request $request)
    {
         $request->validate([
            'name' => ['required', 'string'],
            'date' => ['required', 'date'],
            'location' => ['required', 'string'],
            'desc' => ['required', 'string'],
            'status' => ['required'],
            'image' => ['required', 'image', 'mimes:jpeg,png,jpg,webp', 'max:512'],

            'prices' => ['required', 'array'],
            'prices.*.category_id' => ['required', 'exists:categories,id'],
            'prices.*.distance_id' => ['required', 'exists:distances,id'],
            'prices.*.price' => ['required', 'numeric', 'min:0'],
            'prices.*.discount' => ['nullable', 'numeric', 'min:0'],
        ]);

        if ($request->hasFile('image')) {
            $file = $request->file('image');
            $imageName = 'event-'.time().'-'.rand(100000000, 1000000000000).'.'.$file->extension();
            $imagePath = 'assets/upload/event/'.$imageName;
            $file->move(public_path('assets/upload/event/'), $imageName);
        }

        do {
            $uniqueId = Str::random(12);
        } while (Event::where('uniqueid', $uniqueId)->exists());


        DB::transaction(function () use ($request, $uniqueId, $imagePath) {

            $event = Event::create([
                'company_id' => getLogInCompanyUser()->company_id,
                'name' => $request->name,
                'uniqueid' => $uniqueId,
                'date' => $request->date,
                'location' => $request->location,
                'desc' => $request->desc,
                'status' => $request->status,
                'image' => $imagePath ?? null,
                'slug' => generateUniqueSlug(Event::class, $request->name),
            ]);

            foreach ($request->prices as $row) {
                Ticket::create([
                    'company_id' => getLogInCompanyUser()->company_id,
                    'event_id' => $event->id,
                    'category_id' => $row['category_id'],
                    'distance_id' => $row['distance_id'],
                    'price' => $row['price'],
                    'discount' => $row['discount'] ?? 0.00,
                ]);
            }
        });

        return redirect()->route('company.event')->with('success', 'Successful!');
    }

    public function edit($slug)
    {
        $event = Event::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->firstOrFail();

        $tickets = Ticket::where('company_id', getLogInCompanyUser()->company_id)
            ->where('event_id', $event->id)->get();

        $category = Category::where('company_id', getLogInCompanyUser()->company_id)
            ->where('is_active', true)->get();

        $distances = Distance::where('company_id', getLogInCompanyUser()->company_id)
            ->where('is_active', true)->get();

        return view('company.page.event.edit', compact( 'event', 'tickets', 'category', 'distances' ));
    }


    public function update(Request $request, $slug)
    {
        $request->validate([
            'name' => ['required', 'string'],
            'date' => ['required', 'date'],
            'location' => ['required', 'string'],
            'desc' => ['required', 'string'],
            'status' => ['required'],

            'prices' => ['required', 'array'],
            'prices.*.category_id' => ['required', 'exists:categories,id'],
            'prices.*.distance_id' => ['required', 'exists:distances,id'],
            'prices.*.price' => ['required', 'numeric', 'min:0'],
            'prices.*.discount' => ['nullable', 'numeric', 'min:0'],
        ]);

        $event = Event::where('company_id', getLogInCompanyUser()->company_id)
            ->where('slug', $slug)->firstOrFail();

        /** IMAGE */
        $imagePath = $event->image;
        if ($request->hasFile('image')) {

            if (!empty($event->image) && file_exists(public_path($event->image))) {
                unlink(public_path($event->image));
            }

            $file = $request->file('image');
            $imageName = 'event-'.time().'-'.rand(100000000,999999999).'.'.$file->extension();
            $imagePath = 'assets/upload/event/'.$imageName;
            $file->move(public_path('assets/upload/event/'), $imageName);
        }

        DB::transaction(function () use ($request, $event, $imagePath) {

            /** UPDATE EVENT */
            $event->update([
                'name' => $request->name,
                'date' => $request->date,
                'location' => $request->location,
                'desc' => $request->desc,
                'status' => $request->status,
                'image' => $imagePath,
            ]);

            /** GET SLUGS */
            $slugs = collect($request->prices)->pluck('slug')->toArray();

            /** DELETE OLD TICKETS */
            Ticket::where('event_id', $event->id)
                ->whereNotIn('slug', $slugs)
                ->delete();

            /** UPDATE OR CREATE TICKETS */
            foreach ($request->prices as $row) {
                Ticket::updateOrCreate(
                    [
                        'event_id' => $event->id,
                        'slug' => $row['slug'] ?? null
                    ],
                    [
                        'company_id' => getLogInCompanyUser()->company_id,
                        'category_id' => $row['category_id'],
                        'distance_id' => $row['distance_id'],
                        'price' => $row['price'],
                        'discount' => $row['discount'] ?? 0,
                    ]
                );
            }
        });

        return redirect()->route('company.event')->with('success', 'Updated Successfully!');
    }

    

    public function delete($slug)
    {
        $event = event::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->first();
        if (! $event) {
            return redirect()->route('company.event')->with('error', 'Something wrong!');
        }

        $imagePath = public_path($event->image);

        if (! empty($event->image) && file_exists($imagePath)) {
            unlink($imagePath);
        }
        $event->delete();

        return redirect()->route('company.event')->with('success', 'Successful!');
    }
}
