<?php

namespace App\Http\Controllers\Admin;

use App\Models\Slider;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;
use Illuminate\Support\Facades\Storage;

class SliderController extends Controller
{
    public function index(){
        $sliders = Slider::latest()->paginate(10);
        return view('admin.sliders.index',['sliders'=> $sliders]);
    }

    public function create(){
        return view('admin.sliders.create');
    }

    public function edit($id){
        $slider = Slider::find($id);
        return view('admin.sliders.edit',['slider' => $slider]);
    }
    
    public function store(Request $request){
        $request->validate([
            'title' => 'required|min:3|max:30',
            'sub_title' => 'required|min:3|max:50',
            'title' => 'required|min:3|max:30',
            'slider_image' => 'nullable|image|max:2048',
            'status' => 'required',
        ]);
        $slider = new slider;
        $slider->title = $request->title;
        $slider->sub_title = $request->sub_title;
        $slider->status = $request->status;
        $slider_image = '';
        if ($request->hasFile('slider_image')) {
            $slider_image = uploadImage($request->file('slider_image'), 'sliders');
        }
        $slider->slider_image = $slider_image;
        $slider->save();
        return redirect()->route('admin.sliders.index')->with('success', 'Slider created successfully.');
    }

    public function update(Request $request, Slider $slider){
        $request->validate([
            'title' => 'required|min:3|max:30',
            'sub_title' => 'required|min:3|max:50',
            'slider_image' => 'nullable|image|max:2048',
            'status' => 'required',
        ]);
        $slider->title = $request->title;
        $slider->sub_title = $request->sub_title;
        $slider->status = $request->status;
        if ($request->hasFile('slider_image')) {
            $slider->slider_image = updateImage($request->file('slider_image'), $slider->slider_image, 'sliders');
        }
        $slider->save();
        return redirect()->route('admin.sliders.index')->with('success', 'Slider updated successfully.');
    }

    public function destroy(Slider $slider){
        if ($slider->slider_image) {
            Storage::disk('public')->delete($slider->slider_image);
        }
        $slider->delete();
        return redirect()->route('admin.sliders.index')->with('success', 'Slider deleted successfully.');
    }

}
