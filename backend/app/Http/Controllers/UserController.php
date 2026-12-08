<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\User;
use App\Models\ActivityLog;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\Str;

class UserController extends Controller
{
    private const MAX_LOGIN_ATTEMPTS = 5;
    private const LOCKOUT_SECONDS = 300; // 5 minutes

    private function throttleKey(Request $request): string
    {
        return Str::lower(trim((string) $request->input('email', ''))) . '|' . $request->ip();
    }

    private function checkRateLimit(Request $request)
    {
        $key = $this->throttleKey($request);
        if (RateLimiter::tooManyAttempts($key, self::MAX_LOGIN_ATTEMPTS)) {
            $seconds = RateLimiter::availableIn($key);
            $minutes = (int) ceil($seconds / 60);
            return back()->withErrors([
                'email' => "Too many failed login attempts. Please try again in {$minutes} minute(s)."
            ])->withInput();
        }
        return null;
    }

    public function checkoutAuthSubmit(Request $request)
    {
        $request->validate([
            'email' => 'required|string|email|max:255',
            'password' => 'required|string|min:6|max:255',
            'full_name' => 'nullable|string|max:255',
            'contact' => 'nullable|string|max:30'
        ]);

        if ($lockedResponse = $this->checkRateLimit($request)) {
            return $lockedResponse;
        }

        $email = Str::lower(trim($request->email));
        $user = User::where('email', $email)->first();

        // 1. Existing User -> Verify password strictly (no hardcoded backdoor)
        if ($user) {
            if (!Hash::check($request->password, $user->password)) {
                RateLimiter::hit($this->throttleKey($request), self::LOCKOUT_SECONDS);
                $remaining = max(0, self::MAX_LOGIN_ATTEMPTS - RateLimiter::attempts($this->throttleKey($request)));
                return back()->withErrors([
                    'password' => "Invalid email or password. {$remaining} attempt(s) remaining."
                ])->withInput();
            }

            RateLimiter::clear($this->throttleKey($request));
            $user->update([
                'name' => $request->filled('full_name') ? trim($request->full_name) : $user->name,
                'contact' => $request->filled('contact') ? trim($request->contact) : $user->contact,
            ]);

            Auth::login($user);
            $request->session()->regenerate();
            ActivityLog::create([
                'user_id' => $user->id,
                'type' => ($user->role === 'admin' ? 'ADMIN LOGIN' : 'LOGIN (Unified)'),
                'time' => now()
            ]);

            if ($user->role === 'admin') {
                return redirect()->route('admin.dashboard')->with('success', 'Admin login successful!');
            }
            return redirect('/')->with('success', 'Login successful!');
        }

        // 2. New User -> Always assign standard 'user' role (never admin from public form)
        $name = $request->filled('full_name') ? trim($request->full_name) : explode('@', $email)[0];
        $user = User::create([
            'name' => $name,
            'email' => $email,
            'password' => Hash::make($request->password),
            'contact' => $request->filled('contact') ? trim($request->contact) : 'N/A',
            'role' => 'user',
        ]);

        Auth::login($user);
        $request->session()->regenerate();
        ActivityLog::create(['user_id' => $user->id, 'type' => 'NEW REGISTRATION (Unified)', 'time' => now()]);

        return redirect('/')->with('success', 'Registration successful! You can now resume your checkout.');
    }

    public function loginSubmit(Request $request)
    {
        $request->validate([
            'email' => 'required|string|email|max:255',
            'password' => 'required|string|min:6|max:255'
        ]);

        if ($lockedResponse = $this->checkRateLimit($request)) {
            return $lockedResponse;
        }

        $email = Str::lower(trim($request->email));
        $user = User::where('email', $email)->first();
        $roleRequest = $request->input('role') ?? 'user';

        if ($roleRequest === 'admin') {
            if (!$user || $user->role !== 'admin' || !Hash::check($request->password, $user->password)) {
                RateLimiter::hit($this->throttleKey($request), self::LOCKOUT_SECONDS);
                $remaining = max(0, self::MAX_LOGIN_ATTEMPTS - RateLimiter::attempts($this->throttleKey($request)));
                return back()->withErrors([
                    'password' => "Incorrect Admin Credentials. {$remaining} attempt(s) remaining."
                ])->withInput();
            }

            RateLimiter::clear($this->throttleKey($request));
            Auth::login($user);
            $request->session()->regenerate();
            ActivityLog::create(['user_id' => $user->id, 'type' => 'ADMIN LOGIN', 'time' => now()]);
            return redirect()->route('admin.dashboard');
        }

        // Standard User Login
        if ($user) {
            if (!Hash::check($request->password, $user->password)) {
                RateLimiter::hit($this->throttleKey($request), self::LOCKOUT_SECONDS);
                $remaining = max(0, self::MAX_LOGIN_ATTEMPTS - RateLimiter::attempts($this->throttleKey($request)));
                return back()->withErrors([
                    'password' => "Invalid email or password. {$remaining} attempt(s) remaining."
                ])->withInput();
            }

            RateLimiter::clear($this->throttleKey($request));
            $user->update([
                'name' => $request->filled('full_name') ? trim($request->full_name) : $user->name,
                'contact' => $request->filled('contact') ? trim($request->contact) : $user->contact,
            ]);

            Auth::login($user);
            $request->session()->regenerate();
            ActivityLog::create(['user_id' => $user->id, 'type' => 'LOGIN (Smart)', 'time' => now()]);
            return redirect('/')->with('success', 'Logged in successfully!');
        }

        RateLimiter::hit($this->throttleKey($request), self::LOCKOUT_SECONDS);
        return back()->withErrors(['email' => 'No account found with this email. Please sign up first.'])->withInput();
    }

    public function signupSubmit(Request $request)
    {
        $request->validate([
            'email' => 'required|string|email|max:255',
            'password' => 'required|string|min:6|max:255',
            'full_name' => 'required|string|min:2|max:255',
            'contact' => 'nullable|string|max:30'
        ]);

        $email = Str::lower(trim($request->email));

        // Prevent account takeover: never overwrite an existing user on signup
        if (User::where('email', $email)->exists()) {
            return back()->withErrors([
                'email' => 'An account with this email already exists. Please log in.'
            ])->withInput();
        }

        $user = User::create([
            'name' => trim($request->full_name),
            'email' => $email,
            'password' => Hash::make($request->password),
            'contact' => $request->filled('contact') ? trim($request->contact) : 'N/A',
            'role' => 'user',
        ]);

        Auth::login($user);
        $request->session()->regenerate();
        ActivityLog::create(['user_id' => $user->id, 'type' => 'NEW REGISTRATION', 'time' => now()]);

        return redirect('/')->with('success', 'Account created and logged in successfully!');
    }

    public function updateProfile(Request $request)
    {
        $request->validate([
            'name' => 'required|string|min:2|max:255',
            'contact' => 'nullable|string|max:30',
            'password' => 'nullable|string|min:6|max:255'
        ]);

        $user = Auth::user();

        $updateData = [
            'name' => trim($request->name),
            'contact' => $request->filled('contact') ? trim($request->contact) : 'N/A'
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
            'email' => 'required|string|email|max:255',
            'password' => 'required|string|min:6|max:255',
        ]);

        if ($lockedResponse = $this->checkRateLimit($request)) {
            return $lockedResponse;
        }

        $email = Str::lower(trim($request->email));
        $user = User::where('email', $email)->where('role', 'admin')->first();

        if (!$user || !Hash::check($request->password, $user->password)) {
            RateLimiter::hit($this->throttleKey($request), self::LOCKOUT_SECONDS);
            return back()->withErrors(['password' => 'Invalid Admin Credentials'])->withInput();
        }

        RateLimiter::clear($this->throttleKey($request));
        Auth::login($user);
        $request->session()->regenerate();

        ActivityLog::create([
            'user_id' => $user->id,
            'type' => 'ADMIN LOGIN',
            'time' => now()
        ]);

        return redirect()->route('admin.dashboard');
    }

    public function logout(Request $request)
    {
        $email = Auth::check() ? Auth::user()->email : null;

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
