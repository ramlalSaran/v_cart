<?php

use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Admin\PageController;
use App\Http\Controllers\Admin\CouponController;
use App\Http\Controllers\Admin\SliderController;
use App\Http\Controllers\Admin\DashboardController;
use App\Http\Controllers\Auth\AdminLoginController;

Route::get('/', function () {
    return view('welcome');
});

Route::controller(AdminLoginController::class)->prefix('admin')->name('admin.')->group(function () {
    Route::get('login', 'showLoginForm')->name('login');
    Route::post('login', 'login')->name('login.submit');
    Route::middleware('AdminCheck')->group(function () {
        Route::any('logout', 'logout')->name('logout');
     
        Route::get('change-password', 'changepassword')->name('change-password');
        Route::post('update-password', 'updatepassword')->name('update-password');
    });
});

Route::controller(DashboardController::class)->prefix('admin')->name('admin.')->middleware('AdminCheck')->group(function () {
    Route::get('dashboard', 'index')->name('dashboard');
});

Route::prefix('admin')->name('admin.')->middleware('AdminCheck')->group(function () {
    Route::resource('pages', PageController::class);
});
Route::prefix('admin')->name('admin.')->middleware('AdminCheck')->group(function () {
    Route::resource('sliders', SliderController::class);
});
Route::prefix('admin')->name('admin.')->middleware('AdminCheck')->group(function () {
    Route::resource('coupons', CouponController::class);
});