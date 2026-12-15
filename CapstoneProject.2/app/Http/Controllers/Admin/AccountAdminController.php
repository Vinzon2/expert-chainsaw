<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Http\Controllers\Admin\Traits\AccountRbacRulesTrait;
use App\Http\Requests\Admin\AdminStoreAccountRequest;
use App\Http\Requests\Admin\AdminUpdateAccountRequest;
use App\Models\Household;
use App\Models\Role;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;

class AccountAdminController extends Controller
{
    use AccountRbacRulesTrait;

    public function index(Request $request)
    {
        abort_unless(auth()->user()?->canManageAccounts(), 403, 'You are not authorized to manage accounts.');
        $validated = $request->validate([
            'search' => 'nullable|string|max:100',
            'role'   => 'nullable|string|max:50',
        ]);

        $roles = $this->safeTrackRoles();
        $householdRoleIds = $roles->filter(fn (Role $r) => strtolower((string) $r->name) === 'household')->pluck('role_id');
        $staffRoleIds = $roles->reject(fn (Role $r) => strtolower((string) $r->name) === 'household')->pluck('role_id');

        $query = User::with(['role', 'household'])->where(function ($q) use ($householdRoleIds, $staffRoleIds) {
            $q->whereIn('role_id', $staffRoleIds)
              ->orWhere(fn ($sub) => $sub->whereIn('role_id', $householdRoleIds)->whereHas('household'));
        });

        if (!empty($validated['role'])) {
            $sel = $roles->first(fn (Role $r) => strcasecmp((string) $r->name, (string) $validated['role']) === 0);
            $query->where('role_id', $sel?->role_id ?? 0);
        }

        if (!empty($validated['search'])) {
            $s = $validated['search'];
            $query->where(fn($q) => $q
                ->whereRaw("CONCAT(COALESCE(first_name, ''), ' ', COALESCE(last_name, '')) LIKE ?", ["%{$s}%"])
                ->orWhere('email', 'like', "%{$s}%")
                ->orWhere('username', 'like', "%{$s}%"));
        }

        return view('admin.accounts.index', [
            'users'   => $query->latest()->paginate(50)->withQueryString(),
            'roles'   => $roles,
            'filters' => ['search' => $validated['search'] ?? null, 'role' => $validated['role'] ?? null],
        ]);
    }

    public function create()
    {
        $actor = auth()->user();
        abort_unless($actor?->canManageAccounts(), 403, 'You are not authorized to create accounts.');

        return view('admin.accounts.create', [
            'households' => Household::orderBy('household_id')->get(),
            'roles'      => $this->rolesAssignableBy($actor, true),
        ]);
    }

    public function store(AdminStoreAccountRequest $request)
    {
        $validated = $request->validated();
        $this->assertHouseholdAssigned($validated['role_id'], $validated['household_id'] ?? null);

        try {
            $user = User::create([
                'name'                 => $validated['name'],
                'username'             => $validated['username'],
                'email'                => $validated['email'],
                'contact_number'       => $validated['contact_number'] ?? null,
                'role_id'              => $validated['role_id'],
                'household_id'         => $validated['household_id'] ?? null,
                'password'             => Hash::make($validated['password']),
                'must_change_password' => false,
                'is_active'            => true,
            ]);

            return redirect()->route('admin.accounts.index')->with('success', "Account '{$user->username}' created successfully.");
        } catch (\Exception $e) {
            report($e);
            return back()->withInput()->with('error', 'Unable to create the account. Please check the information and try again.');
        }
    }

    public function edit(User $user)
    {
        $actor = auth()->user();
        $this->assertSafeTrackAccount($user);
        $this->assertCanEditAccount($actor, $user);

        return view('admin.accounts.edit', [
            'user'       => $user,
            'households' => Household::orderBy('household_id')->get(),
            'roles'      => $this->rolesEditableBy($actor, $user),
        ]);
    }

    public function update(AdminUpdateAccountRequest $request, User $user)
    {
        $actor = auth()->user();
        $this->assertSafeTrackAccount($user);
        $this->assertCanEditAccount($actor, $user);
        $validated = $request->validated();
        $this->assertHouseholdAssigned($validated['role_id'], $validated['household_id'] ?? null);

        try {
            $payload = [
                'name'           => $validated['name'],
                'username'       => $validated['username'],
                'email'          => $validated['email'],
                'contact_number' => $validated['contact_number'] ?? null,
                'role_id'        => $validated['role_id'],
                'household_id'   => $validated['household_id'] ?? null,
            ];
            if (!empty($validated['password'])) {
                $payload['password'] = Hash::make($validated['password']);
                if (!empty($user->household_id)) {
                    $payload['must_change_password'] = false;
                    $payload['temp_password'] = null;
                }
            }
            $user->update($payload);

            return redirect()->route('admin.accounts.index')->with('success', "Account '{$user->username}' updated successfully.");
        } catch (\Exception $e) {
            report($e);
            return back()->withInput()->with('error', 'Unable to update the account. Please try again.');
        }
    }

    public function destroy(User $user)
    {
        $actor = auth()->user();
        $this->assertSafeTrackAccount($user);
        $this->assertCanEditAccount($actor, $user);

        if ($user->user_id === $actor->user_id) {
            return back()->with('error', 'You cannot delete your own account.');
        }

        try {
            $username = $user->username;
            \Illuminate\Support\Facades\DB::transaction(function () use ($user) {
                $userRestrictTables = [
                    'audit_logs'               => 'user_id',
                    'password_reset_requests'  => 'user_id',
                    'remembered_devices'       => 'user_id',
                    'member_status_logs'       => 'reported_by_user_id',
                    'incident_archives'        => 'archived_by_admin_id',
                    'landing_inquiries'        => 'handled_by_user_id',
                    'rescue_priority_settings' => 'updated_by_user_id',
                ];
                foreach ($userRestrictTables as $table => $column) {
                    if (\Illuminate\Support\Facades\Schema::hasTable($table) && \Illuminate\Support\Facades\Schema::hasColumn($table, $column)) {
                        \Illuminate\Support\Facades\DB::table($table)->where($column, $user->user_id)->delete();
                    }
                }
                $user->delete();
            });
            return redirect()->route('admin.accounts.index')->with('success', "Account '{$username}' deleted successfully.");
        } catch (\Exception $e) {
            report($e);
            return back()->with('error', 'Unable to delete the account. Please try again.');
        }
    }
}
