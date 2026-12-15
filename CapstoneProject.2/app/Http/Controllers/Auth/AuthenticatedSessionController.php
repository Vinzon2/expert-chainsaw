<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\RateLimiter;
use Illuminate\Support\Str;

class AuthenticatedSessionController extends Controller
{
    public function create()
    {
        return view('auth.login');
    }

    public function store(Request $request)
    {
        $loginInput = $request->input('login') ?? $request->input('email') ?? $request->input('username');
        if ($loginInput !== null) {
            $request->merge(['login' => $loginInput]);
        }

        $request->validate([
            'login'    => 'required|string',
            'password' => 'required|string',
        ]);

        $loginInput = trim((string) $request->input('login'));
        $password   = (string) $request->input('password');

        // Log login attempt (excluding password)
        \Log::info('Login attempt', [
            'login' => $loginInput,
            'ip'    => $request->ip(),
        ]);

        $key = Str::transliterate(Str::lower($loginInput) . '|' . $request->ip());

        if (RateLimiter::tooManyAttempts($key, 5)) {
            $seconds = RateLimiter::availableIn($key);
            return back()->withErrors([
                'login' => "Too many login attempts. Please try again in {$seconds} seconds.",
            ])->withInput($request->only('login'));
        }

        // 1. Search user by email, username, or household_id
        $user = User::where('email', $loginInput)
            ->orWhere('username', $loginInput)
            ->orWhere('household_id', $loginInput)
            ->first();

        // 2. If member ID provided (e.g. HM-8560-1), resolve to the single household account
        if (!$user && str_starts_with(strtoupper($loginInput), 'HM-')) {
            $member = \App\Models\Member::where('member_id', $loginInput)->first();
            if ($member && !empty($member->household_id)) {
                $user = User::where('household_id', $member->household_id)->first();
            }
        }

        if (!$user || !Hash::check($password, $user->password)) {
            RateLimiter::hit($key);
            return back()
                ->withErrors(['login' => 'The provided credentials do not match our records.'])
                ->withInput($request->only('login'));
        }

        Auth::login($user, $request->boolean('remember'));

        RateLimiter::clear($key);
        $request->session()->regenerate();

        if (Auth::user()->must_change_password) {
            return redirect()->route('password.change')
                ->with('warning', 'You must change your password before continuing.');
        }

        $role = auth()->user()->normalizedRole();
        // Redirect users to the correct dashboard based on their role.
        if ($role === 'household') {
            return redirect()->route('household.dashboard')
                ->with('success', 'Logged in successfully.');
        }

        return redirect()->route('admin.dashboard')
            ->with('success', 'Logged in successfully.');
    }

    public function destroy(Request $request)
    {
        Auth::guard('web')->logout();
        $request->session()->invalidate();
        $request->session()->regenerateToken();
        return redirect()->route('login');
    }
}
