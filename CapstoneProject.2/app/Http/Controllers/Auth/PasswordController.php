<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Validation\Rules\Password;

class PasswordController extends Controller
{
    /**
     * Show the change password form.
     */
    public function create()
    {
        return view('auth.change-password');
    }

    /**
     * Handle password change request.
     */
    public function update(Request $request)
    {
        $request->validate([
            'current_password' => ['required', 'current_password'],
            'password'         => ['required', 'confirmed', Password::min(8)->mixedCase()->numbers()],
        ]);

        $user = Auth::user();
        $newHashed = Hash::make($request->password);

        $user->update([
            'password'             => $newHashed,
            'must_change_password' => false,
            ...(!empty($user->household_id) ? ['temp_password' => null] : []),
        ]);

        if (!empty($user->household_id)) {
            \App\Models\User::where('household_id', $user->household_id)->update([
                'password'             => $newHashed,
                'must_change_password' => false,
                'temp_password'        => null,
            ]);
        }

        return redirect()->route('dashboard')
            ->with('success', 'Password changed successfully.');
    }
}
