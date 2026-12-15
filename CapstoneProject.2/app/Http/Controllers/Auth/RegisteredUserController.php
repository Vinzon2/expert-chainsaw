<?php

namespace App\Http\Controllers\Auth;

use App\Http\Controllers\Controller;
use App\Models\Role;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;

class RegisteredUserController extends Controller
{
    public function create()
    {
        $isFirstUser = User::count() === 0;

        if (!$isFirstUser && (!auth()->check() || !auth()->user()->can('register_accounts'))) {
            abort(403, 'You are not authorized to register a new account.');
        }

        if ($isFirstUser) {
            $roles = Role::where('name', 'Captain')->get();
        } else {
            $allowedRoleNames = auth()->user()->isCaptain()
                ? ['Captain', 'Encoder', 'Household']
                : ['Encoder', 'Household'];

            $roles = Role::whereIn('name', $allowedRoleNames)
                ->get()
                ->unique(fn($r) => $r->name)
                ->reject(function ($r) {
                    $norm = strtolower((string) ($r->name ?? ''));
                    $key  = strtolower((string) ($r->role_key ?? ''));
                    if (in_array($norm, ['captain', 'encoder', 'super admin'], true) || in_array($key, ['captain', 'encoder', 'super_admin'], true)) {
                        return User::where('role_id', $r->role_id)->exists();
                    }
                    return false;
                })
                ->values();
        }

        return view('auth.register', [
            'roles'       => $roles,
            'isFirstUser' => $isFirstUser,
        ]);
    }

    public function store(Request $request)
    {
        $isFirstUser = User::count() === 0;

        if (!$isFirstUser && (!auth()->check() || !auth()->user()->can('register_accounts'))) {
            abort(403, 'You are not authorized to create user accounts.');
        }

        $rules = [
            'name'     => 'required|string|max:255',
            'email'    => 'required|string|email|max:255|unique:users,email',
            'password' => 'required|string|min:8|confirmed',
        ];

        if (!$isFirstUser) {
            $rules['role_id'] = 'required|exists:roles,role_id';
        }

        $validated = $request->validate($rules);

        if ($isFirstUser) {
            $role = Role::where('name', 'Captain')->first();
            if (!$role) {
                abort(500, 'Captain role not configured. Run seeders.');
            }
        } else {
            $role = Role::find($validated['role_id']);

            $allowedRoles = auth()->user()->isCaptain()
                ? ['Captain', 'Encoder', 'Household']
                : ['Encoder', 'Household'];

            if (!in_array($role->name, $allowedRoles, true)) {
                abort(403, 'You are not authorized to assign this role.');
            }

            $norm = strtolower((string) ($role->name ?? ''));
            $key  = strtolower((string) ($role->role_key ?? ''));
            if (in_array($norm, ['captain', 'encoder', 'super admin'], true) || in_array($key, ['captain', 'encoder', 'super_admin'], true)) {
                if (User::where('role_id', $role->role_id)->exists()) {
                    abort(422, "An account for {$role->name} already exists. The system only permits one {$role->name} account.");
                }
            }
        }

        $user = User::create([
            'name'                 => $validated['name'],
            'email'                => $validated['email'],
            'password'             => Hash::make($validated['password']),
            'role_id'              => $role->role_id,
            'must_change_password' => false,
        ]);

        // Only auto-login the very first user (the Captain bootstrap)
        if ($isFirstUser) {
            Auth::login($user);
        }

        return redirect()->route('dashboard')->with('success', 'User account created successfully.');
    }
}
