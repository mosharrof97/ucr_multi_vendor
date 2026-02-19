<?php

namespace App\Http\Controllers\Company;

use App\Http\Controllers\Controller;
use App\Models\Blog;
use Illuminate\Http\Request;

class BlogController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        $blogs = Blog::where('company_id', getLogInCompanyUser()->company_id)->orderBy('id', 'desc')->get();

        return view('company.page.blog.list', compact('blogs'));
    }

    /**
     * Show the form for creating a new resource.
     */
    public function create()
    {

        return view('company.page.blog.create');
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $request->validate([
            'title' => ['required', 'string'],
            'desc' => ['required', 'string'],
            'status' => ['required'],
            'image' => ['required', 'image', 'max:2048', 'mimes:jpg,jpeg'],
        ]);

        if ($request->hasFile('image')) {
            $file = $request->file('image');
            $imageName = 'blog_'.time().'-'.rand(10000, 10000000).'.'.$file->extension();
            $file->move(public_path('assets/upload/blog'), $imageName);
            $imageNamePath = 'assets/upload/blog/'.$imageName;
        }

        $data = [
            'company_id' => getLogInCompanyUser()->company_id,
            'title' => $request->title,
            'desc' => $request->desc,
            'status' => $request->status,
            'image' => $imageNamePath,
            'slug' => generateUniqueSlug(Blog::class, $request->title),
        ];

        Blog::create($data);

        // return redirect()->back()->withErrors($validator)->withInput();
        return redirect()->route('company.blog')->with('success', 'Blog Create Successful!');
    }

    /**
     * Display the specified resource.
     */
    public function show(string $slug)
    {
        return view('company.page.blog.view', compact('blogs'));
    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(string $slug)
    {
        $blog = Blog::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->first();

        return view('company.page.blog.edit', compact('blog'));
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, string $slug)
    {
        $request->validate([
            'title' => ['required', 'string'],
            'desc' => ['required', 'string'],
            'status' => ['required'],
            'image' => ['nullable', 'image', 'max:2048', 'mimes:jpg,jpeg'],
        ]);

        $blog = Blog::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->first();
        if (! $blog) {
            return redirect()->route('company.blog')->with('error', 'Something is Wrong!');
        }

        $imageName = '';
        if ($request->hasFile('image')) {
            $imagePath = $blog->image;

            if (! empty($blog->image) && file_exists($imagePath)) {
                unlink($imagePath);
            }

            $file = $request->file('image');
            $imageName = 'blog_'.time().'-'.rand(10000, 10000000).'.'.$file->extension();
            $file->move(public_path('assets/upload/blog'), $imageName);
            $imageNamePath = 'assets/upload/blog/'.$imageName;

        } else {
            $imageNamePath = $request->old_image;
        }

        $data = [
            'title' => $request->title,
            'desc' => $request->desc,
            'status' => $request->status,
            'image' => $imageNamePath,
        ];

        $blog->update($data);

        return redirect()->route('company.blog')->with('success', 'Update Successful!');
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(string $slug)
    {
        $blog = Blog::where('company_id', getLogInCompanyUser()->company_id)->where('slug', $slug)->first();
        if (! $blog) {
            return redirect()->route('company.blog')->with('error', 'Something is Wrong!');
        }

        $imagePath = $blog->image;

        if (! empty($blog->image) && file_exists($imagePath)) {
            unlink($imagePath);
        }

        // $file->move(public_path('assets/img/admin/about/'),$imageName);
        $blog->delete();

        return redirect()->route('company.blog')->with('success', 'Delete Successful!');
    }
}
