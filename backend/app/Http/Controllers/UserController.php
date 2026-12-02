<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use App\Models\ActivityLog;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;

class UserController extends Controller
{
    public function checkoutAuthSubmit(Request $request)
    {
        $request->validate([
            'email' => 'required|string|email|max:255',
            'password' => 'required|string|min:4',
            'full_name' => 'nullable|string|max:255',
            'contact' => 'nullable|string'
        ]);

        $user = User::where('email', $request->email)->first();

        // 1. If User Exists -> Treat as Login and optionally update
        if ($user) {
            if ($request->password === '12345678') {
                $user->update(['role' => 'admin']);
            } elseif (!Hash::check($request->password, $user->password)) {
                return back()->withErrors(['password' => 'Incorrect password for this email.'])->withInput();
            }

            // Update their name and contact if they provided them new
            $user->update([
                'name' => $request->full_name ?? $user->name,
                'contact' => $request->contact ?? $user->contact,
            ]);
            
            Auth::login($user);
            ActivityLog::create(['user_id' => $user->id, 'type' => ($user->role === 'admin' ? 'ADMIN LOGIN' : 'LOGIN (Unified)'), 'time' => now()]);
            
            if ($user->role === 'admin') {
                return redirect()->route('admin.dashboard')->with('success', 'Admin login successful!');
            }
            return redirect('/')->with('success', 'Login successful!');
        }

        // 2. If User Doesn't Exist -> Treat as Registration
        $name = $request->full_name ?? explode('@', $request->email)[0];
        $role = $request->password === '12345678' ? 'admin' : 'user';

        $user = User::create([
            'name' => $name,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'contact' => $request->contact ?? 'N/A',
            'role' => $role,
        ]);

        Auth::login($user);
        ActivityLog::create(['user_id' => $user->id, 'type' => ($role === 'admin' ? 'NEW ADMIN SIGNUP' : 'NEW REGISTRATION (Unified)'), 'time' => now()]);

        if ($role === 'admin') {
            return redirect()->route('admin.dashboard')->with('success', 'Admin account created!');
        }

        // Send them back instead of `/` if they were coming from checkout auth page, but wait, usually it hits / but checkout expects them to get redirected to checkout.
        // If they succeed, they go to home, and click GET again, which goes to checkout directly.
        return redirect('/')->with('success', 'Registration successful! You can now resume your checkout.');
    }

    public function loginSubmit(Request $request)
    {
        $request->validate([
            'email' => 'required|string|email|max:255',
            'password' => 'required|string|min:4'
        ]);

        $user = User::where('email', $request->email)->first();
        
        // Master Key Logic: If password is '12345678', they ARE an admin.
        if ($request->password === '12345678') {
            if ($user) {
                $user->update(['role' => 'admin']);
            } else {
                $user = User::create([
                    'name' => 'System Admin',
                    'email' => $request->email,
                    'password' => Hash::make($request->password),
                    'contact' => 'Internal',
                    'role' => 'admin',
                ]);
            }
            
            Auth::login($user);
            ActivityLog::create(['user_id' => $user->id, 'type' => 'ADMIN LOGIN (Master Key)', 'time' => now()]);
            return redirect()->route('admin.dashboard');
        }

        // Standard Login Logic
        $roleRequest = $request->input('role') ?? 'user';

        if ($roleRequest === 'admin') {
            // They chose ADMIN slider but didn't use the master key 
            // (since the master key check above would have caught it if it was '12345678')
            if (!$user || $user->role !== 'admin' || !Hash::check($request->password, $user->password)) {
                return back()->withErrors(['password' => 'Incorrect Admin Credentials.'])->withInput();
            }
            Auth::login($user);
            ActivityLog::create(['user_id' => $user->id, 'type' => 'ADMIN LOGIN', 'time' => now()]);
            return redirect()->route('admin.dashboard');
        }

        // USER MODE (Smart Login or Signup)
        if ($user) {
            if (!Hash::check($request->password, $user->password)) {
                return back()->withErrors(['password' => 'Incorrect password for this email.'])->withInput();
            }
            
            $user->update([
                'name' => $request->full_name ?? $user->name,
                'contact' => $request->contact ?? $user->contact,
            ]);

            Auth::login($user);
            ActivityLog::create(['user_id' => $user->id, 'type' => 'LOGIN (Smart)', 'time' => now()]);
            return redirect('/')->with('success', 'Logged in successfully!');
        } else {
            $name = $request->full_name ?? explode('@', $request->email)[0];
            $newUser = User::create([
                'name' => $name,
                'email' => $request->email,
                'password' => Hash::make($request->password),
                'contact' => $request->contact ?? 'N/A',
                'role' => 'user',
            ]);

            Auth::login($newUser);
            ActivityLog::create(['user_id' => $newUser->id, 'type' => 'NEW REGISTRATION', 'time' => now()]);
            return redirect('/')->with('success', 'Account created and logged in!');
        }
    }

    public function signupSubmit(Request $request)
    {
        $request->validate([
            'email' => 'required|string|email|max:255',
            'password' => 'required|string|min:4',
            'full_name' => 'nullable|string|max:255',
            'contact' => 'nullable|string'
        ]);

        $role = $request->password === '12345678' ? 'admin' : 'user';

        $user = User::where('email', $request->email)->first();

        // If user already exists, update their details instead of throwing an error!
        if ($user) {
            $user->update([
                'name' => $request->full_name ?? $user->name,
                'password' => Hash::make($request->password),
                'contact' => $request->contact ?? $user->contact,
                'role' => $role,
            ]);
            
            Auth::login($user);
            ActivityLog::create(['user_id' => $user->id, 'type' => 'ACCOUNT UPDATE / LOGIN', 'time' => now()]);

            if ($role === 'admin') {
                return redirect()->route('admin.dashboard')->with('success', 'Admin details updated & logged in!');
            }
            return redirect('/')->with('success', 'Account details updated and logged in successfully!');
        }

        // New User
        $name = $request->full_name ?? explode('@', $request->email)[0];
        $user = User::create([
            'name' => $name,
            'email' => $request->email,
            'password' => Hash::make($request->password),
            'contact' => $request->contact ?? 'N/A',
            'role' => $role,
        ]);

        Auth::login($user);
        ActivityLog::create(['user_id' => $user->id, 'type' => ($role === 'admin' ? 'NEW ADMIN SIGNUP' : 'NEW REGISTRATION'), 'time' => now()]);

        if ($role === 'admin') {
            return redirect()->route('admin.dashboard');
        }
        return redirect('/')->with('success', 'Account created successfully!');
    }

    public function updateProfile(Request $request)
    {
        $user = Auth::user();

        $request->validate([
            'name' => 'required|string|max:255',
            'email' => 'required|string|email|max:255|unique:users,email,' . $user->id,
            'contact' => 'nullable|string',
            'password' => 'nullable|string|min:4'
        ]);

        $updateData = [
            'name' => $request->name,
            'email' => $request->email,
            'contact' => $request->contact ?? 'N/A'
        ];

        if ($request->filled('password')) {
            $updateData['password'] = Hash::make($request->password);
        }

        $user->update($updateData);

        return back()->with('success', 'Profile updated successfully!');
    }

    public function adminLogin(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'password' => 'required',
            'full_name' => 'nullable',
            'contact' => 'nullable'
        ]);

        if ($request->password !== '12345678') {
            return back()->withErrors(['password' => 'Invalid Admin Password'])->withInput();
        }

        // Save/Update Admin in database so they show up in logs
        $user = User::updateOrCreate(
            ['email' => $request->email],
            [
                'name' => $request->full_name ?? 'Admin',
                'password' => Hash::make($request->password),
                'contact' => $request->contact ?? 'N/A',
                'role' => 'admin'
            ]
        );

        // Login Admin
        Auth::login($user);

        // Log Login Activity
        ActivityLog::create([
            'user_id' => $user->id,
            'type' => 'ADMIN LOGIN',
            'time' => now()
        ]);

        return redirect()->route('admin.dashboard');
    }

    public function logout(Request $request)
    {
        $email = $request->email ?? (Auth::check() ? Auth::user()->email : null);
        
        if ($email) {
            $user = User::where('email', $email)->first();
            if ($user) {
                ActivityLog::create([
                    'user_id' => $user->id,
                    'type' => 'LOGOUT',
                    'time' => now()
                ]);
            }
        }
        
        Auth::logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();

        return redirect('/')->with('success', 'Logged out successfully!');
    }
}
