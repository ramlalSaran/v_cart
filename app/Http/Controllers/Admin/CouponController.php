<?php

namespace App\Http\Controllers\Admin;

use App\Models\Coupon;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

class CouponController extends Controller
{
    public function index(){
        $coupons = Coupon::orderBy('id', 'desc')->paginate(10);
        return view('admin.coupons.index',compact('coupons'));
    }
    public function create(){
        return view('admin.coupons.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'title' => 'required|string|max:100',
            'coupon_code' => 'required|string|max:50|unique:coupons,coupon_code',
            'valid_from' => 'required|date',
            'valid_to' => 'required|date|after_or_equal:valid_from',
            'discount_amount' => 'required|numeric|min:0',
            'status' => 'required|boolean',
        ]);

        Coupon::create($request->only([
            'title',
            'coupon_code',
            'valid_from',
            'valid_to',
            'discount_amount',
            'status'
        ]));

        return redirect()->route('admin.coupons.index')->with('success', 'Coupon created successfully!');
    }

    public function edit($id){
        $coupon = Coupon::find($id);
        return view('admin.coupons.edit',compact('coupon'));
    }

    public function update(Request $request, $id)
    {
        $coupon = Coupon::findOrFail($id);

        $request->validate([
            'title' => 'required|string|max:100',
            'coupon_code' => 'required|string|max:50|unique:coupons,coupon_code,' . $coupon->id,
            'valid_from' => 'required|date',
            'valid_to' => 'required|date|after_or_equal:valid_from',
            'discount_amount' => 'required|numeric|min:0',
            'status' => 'required|boolean',
        ]);

        $coupon->update([
            'title' => $request->title,
            'coupon_code' => $request->coupon_code,
            'valid_from' => $request->valid_from,
            'valid_to' => $request->valid_to,
            'discount_amount' => $request->discount_amount,
            'status' => $request->status,
        ]);

        return redirect()->route('admin.coupons.index')->with('success', 'Coupon updated successfully!');
    }

    public function destroy(Request $request , $id){
        $coupon = Coupon::find($id);
        $coupon->delete();
        return redirect()->route('admin.coupons.index')->with('success','Coupon code deleted successfully!');
    }
}
