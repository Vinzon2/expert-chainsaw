<?php

namespace App\Http\Controllers\API;

use App\Http\Controllers\Controller;
use App\Http\Controllers\API\Traits\AuthenticatesCandidatesTrait;
use App\Models\Role;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Hash;

class AuthController extends Controller
{
    use AuthenticatesCandidatesTrait;

    public function register(Request $request): JsonResponse
    {
        if (!auth()->check() || !auth()->user()->isCaptain()) {
            return response()->json([
                'status'  => 'error',
                'message' => 'Forbidden: only Captain can create accounts.',
            ], 403);
        }

        $validated = $request->validate([
            'name'     => 'required|string|max:255',
            'email'    => 'required|string|email|max:255|unique:users,email',
            'password' => 'required|string|min:8|confirmed',
            'role_id'  => 'required|exists:roles,role_id',
        ]);

        $role = Role::find($validated['role_id']);
        $norm = strtolower((string) ($role?->name ?? ''));
        $key  = strtolower((string) ($role?->role_key ?? ''));
        $isUniqueAdmin = in_array($norm, ['super admin', 'captain', 'encoder'], true) || in_array($key, ['super_admin', 'captain', 'encoder'], true);
        
        if ($isUniqueAdmin && User::where('role_id', $role->role_id)->exists()) {
            return response()->json([
                'status'  => 'error',
                'message' => "An account with role {$role->name} already exists. Creating additional administrative accounts is not permitted.",
            ], 422);
        }

        $user = User::create([
            'name'                 => $validated['name'],
            'email'                => $validated['email'],
            'password'             => Hash::make($validated['password']),
            'role_id'              => $validated['role_id'],
            'must_change_password' => false,
        ]);

        $user->load('role');

        return response()->json([
            'status'  => 'success',
            'message' => 'User registered successfully',
            'data'    => $user,
        ], 201);
    }

    public function login(Request $request): JsonResponse
    {
        $loginInput = trim((string) ($request->input('login') ?? $request->input('username') ?? $request->input('email') ?? $request->input('member_id')));
        $password   = (string) $request->input('password');

        if (empty($loginInput) || empty($password)) {
            return response()->json([
                'status'  => 'error',
                'message' => 'Login identifier and password are required',
            ], 422);
        }

        [$candidates, $activeMember] = $this->resolveCandidatesAndActiveMember($loginInput);
        $user = $candidates->first(fn($u) => Hash::check($password, $u->password));

        if (!$user) {
            return response()->json(['status' => 'error', 'message' => 'Invalid credentials'], 401);
        }

        $user->load(['role', 'household.members']);
        $members = $user->household ? $user->household->members : [];
        $token   = $user->createToken('api-token')->plainTextToken;

        return response()->json([
            'status'  => 'success',
            'message' => 'Login successful',
            'data'    => [
                'user'           => $user,
                'token'          => $token,
                'household'      => $user->household,
                'members'        => $members,
                'active_member'  => $activeMember,
            ],
        ], 200);
    }

    public function logout(Request $request): JsonResponse
    {
        $user = $request->user();
        if ($user?->currentAccessToken()) {
            $user->currentAccessToken()->delete();
        }

        return response()->json(['status' => 'success', 'message' => 'Logged out successfully'], 200);
    }

    public function changePassword(Request $request): JsonResponse
    {
        $validated = $request->validate([
            'current_password' => 'required|string',
            'new_password'     => 'required|string|min:8|confirmed',
        ]);

        $user = $request->user();
        if (!Hash::check($validated['current_password'], $user->password)) {
            return response()->json(['status' => 'error', 'message' => 'Current password is incorrect'], 403);
        }

        $newHashed = Hash::make($validated['new_password']);
        $user->update(['password' => $newHashed, 'must_change_password' => false]);

        if (!empty($user->household_id)) {
            User::where('household_id', $user->household_id)->update([
                'password'             => $newHashed,
                'must_change_password' => false,
            ]);
        }

        return response()->json(['status' => 'success', 'message' => 'Password changed successfully'], 200);
    }
}
