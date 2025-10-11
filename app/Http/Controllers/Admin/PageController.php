<?php

namespace App\Http\Controllers\Admin;

use App\Models\Page;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Storage;

class PageController extends Controller
{
    public function index()
    {
         $pages = Page::latest()->paginate(10);
        return view('admin.pages.index',compact('pages'));
    }
    public function create()
    {
        return view('admin.pages.create');
    }
    public function edit($id)
    {
        $page = Page::findOrFail($id);

        return view('admin.pages.edit', compact('page'));
    }
    public function store(Request $request)
    {
        // Validate and store the page
        $request->validate([
            'title' => 'required|string|max:255',
            'heading' => 'nullable|string|max:255',
            'content' => 'required|string',
            'image' => 'nullable|image|max:2048',
            'status' => 'required|boolean',

        ],[
            'title.required' => 'The title field is required.',
            'content.required' => 'The content field is required.',
            'image.image' => 'The uploaded file must be an image.',
            'image.max' => 'The image size must not exceed 2MB.',
            'status.required' => 'The status field is required.',
            'status.boolean' => 'The status field must be true or false.',
        ]);
        $data = $request->only(['title', 'heading', 'content', 'status']);
        if ($request->hasFile('image')) {
            $data['image'] = uploadImage($request->file('image'), 'pages');
        }
        Page::create($data);
        return redirect()->route('admin.pages.index')->with('success', 'Page created successfully.');
    }

    public function update(Request $request, Page $page)
    {
        $request->validate([
            'title' => 'required|string|max:255',
            'heading' => 'nullable|string|max:255',
            'content' => 'required|string',
            'image' => 'nullable|image|max:2048',
            'status' => 'required|boolean',
        ], [
            'title.required' => 'The title field is required.',
            'content.required' => 'The content field is required.',
            'image.image' => 'The uploaded file must be an image.',
            'image.max' => 'The image size must not exceed 2MB.',
            'status.required' => 'The status field is required.',
            'status.boolean' => 'The status field must be true or false.',
        ]);
        $data = $request->only(['title', 'heading', 'content', 'status']);
        $data['image'] = updateimage($request->file('image'), $page->image, 'pages');
        $page->update($data);

        return redirect()->route('admin.pages.index')->with('success', 'Page updated successfully.');
    }

    public function destroy(Page $page)
    {
        if ($page->image) {
            Storage::disk('public')->delete($page->image);
        }
        $page->delete();
        return redirect()->route('admin.pages.index')->with('success', 'Page deleted successfully.');
    }

}
