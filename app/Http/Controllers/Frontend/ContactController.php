<?php

namespace App\Http\Controllers\Frontend;

use App\Models\Contact;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

class ContactController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return view('frontend.page.contact');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'name'=>['required'],
            'phone' => ['required', 'regex:/^[0-9]{11}$/'],
            'email'=>['required'],
            'subject'=>['required'],
            'message'=>['required'],
        ]);

        $data = [
            'name'=>$request->name,
            'phone'=>$request->phone,
            'email'=>$request->email,
            'subject'=>$request->subject,
            'message'=>$request->message,
        ];


        Contact::create($data);

        return redirect()->route('message')->with('success','Message send successful!');
    }

    /**
     * Display all contact list.
     */
    public function list()
    {
        $contacts = Contact::orderBy('id','desc')->get();
        return view('admin.page.contact.list',compact('contacts'));
    }

    /**
     * Display the specified resource.
     */
    public function show(string $id)
    {
        $contact = Contact::where('id',$id)->first();

        return view('admin.page.contact.show',compact('contact'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request)
    {
        $contact = Contact::where('id',$request->id)->first();

        if($contact->is_seen == false){
            $contact->update(['is_seen' => true]);
            return response()->json(['success' => 'View successfully']);
        }

        return response()->json(['success' => 'Already seen!']);
    }
}
