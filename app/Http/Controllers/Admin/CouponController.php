<?php

namespace App\Http\Controllers\Admin;

use App\Models\Coupon;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

class CouponController extends Controller
{
    public function index(){
        $coupons = Coupon::all();
        return view('admin.coupons.index',compact($coupons));
    }
    public function create(){
        return view('admin.coupons.create');
    }
    public function store(Request $request){
       
       
    }
    public function edit($id){
        $coupon = Coupon::find($id);
        return view('admin.coupons.edit',compact($coupon));
    }
    public function update(Request $request , $id){
        $coupon = Coupon::find($id);
       
    }
    public function delete(Request $request , $id){
        $coupon = Coupon::find($id);
        $coupon->delete();
        return redirect()->route('admin.coupons.index')->with('success','Coupon code deleted successfully!');
    }
}
