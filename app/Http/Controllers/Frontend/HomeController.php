<?php

namespace App\Http\Controllers\Frontend;

use App\Models\Blog;
use App\Models\About;
use App\Models\Event;
use App\Models\Order;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

class HomeController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $about = About::first();
        $events = Event::where('is_active',true)->where('status',2)->latest()->take(3)->get();
        $blogs = Blog::query()->where('is_active', true)->latest()->take(3)->get(); 
        return view('frontend.page.index', compact(['about','events','blogs']));
    }

    public function about()
    {
        $about = About::first();
        return view('frontend.page.about', compact('about'));
    }

    public function events()
    {
        $events = Event::where('is_active',true)->where('status',2)->orderBy('id','desc')->paginate(10);
        return view('frontend.page.events', compact('events'));
    }

    public function blog()
    {
        $blogs = Blog::query()->where('is_active', true)->orderBy('id', 'desc')->paginate(20); 
        $latestBlogs = Blog::latest()->paginate(3);
        return view('frontend.page.blog', compact(['blogs','latestBlogs']));
    }

    public function appliedShow($slug)
    {
        $order = Order::where('slug', $slug)->firstOrFail();

        return view('frontend.page.applied.applied-show', compact('order'));
    }

    public function appliedList(Request $request)
    {
        $applies = collect();

        if ($request->filled('phone')) {
            $request->validate([
                'phone' => ['required', 'regex:/^(01[3-9][0-9]{8})$/'],
            ], [
                'phone.required' => 'মোবাইল নাম্বার দিতে হবে',
                'phone.regex' => 'সঠিক ১১ সংখ্যার মোবাইল নাম্বার লিখুন (যেমন 017xxxxxxxx)',
            ]);

            $applies = Order::where('is_active', true)
                ->where('phone', $request->phone)
                ->orderBy('id', 'desc')
                ->get();
        }

        return view('frontend.page.applied.applied-list', compact('applies'));
    }
}
