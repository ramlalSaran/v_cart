<?php

namespace App\Http\Controllers\Auth;

use Hash;
use Illuminate\Http\Request;
use App\Http\Controllers\Controller;

class AdminLoginController extends Controller
{
    public function showLoginForm()
    {
        return view('auth.admin-login');
    }

    public function login(Request $request)
    {
       
        $request->validate([
            'email' => 'required|email',
            'password' => 'required|min:6',
        ], [
            'email.required' => 'Email is required',
            'email.email' => 'Enter a valid email address',
            'password.required' => 'Password is required',
            'password.min' => 'Password must be at least 6 characters',
        ]);

      
        $credentials = $request->only('email', 'password');

        if (auth()->attempt($credentials)) {
           
            if (auth()->user()->is_admin) {
                return redirect()->route('admin.dashboard')
                                ->with('success', 'Welcome back, Admin!');
            } else {
                auth()->logout();
                return back()->with('error', 'You are not authorized to access the admin panel.');
            }
        } else {
            return back()->with('error', 'Invalid email or password.');
        }
    }

    public function logout(Request $request)
    {
        auth()->logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect()->route('admin.login')
                        ->with('success', 'You have been logged out successfully.');
    }

    public function changepassword(){
        return view('auth.admin-change-password');
    }
    
    public function updatepassword(Request $request){
        $request->validate([
            'current_password' => 'required',
            'new_password' => 'required|min:6',
        ], [
            'current_password.required' => 'Current password is required',
            'new_password.required' => 'New password is required',
            'new_password.min' => 'New password must be at least 6 characters',
        ]);

        if (!Hash::check($request->current_password, auth()->user()->password)) {
            return back()->with('error', 'Current password is incorrect.');
        }

        auth()->user()->update([
            'password' => $request->new_password
        ]);
        $this->logout($request);
        return back()->with('success', 'Password updated successfully.');
    }

}
