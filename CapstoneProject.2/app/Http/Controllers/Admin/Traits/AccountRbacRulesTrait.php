<?php

namespace App\Http\Controllers\Admin\Traits;

use App\Models\Role;
use App\Models\User;
use Illuminate\Database\Eloquent\Collection;

trait AccountRbacRulesTrait
{
    protected const SAFETRACK_ROLES = ['Super Admin', 'Captain', 'Encoder', 'Household'];

    protected function safeTrackRoles(): Collection
    {
        Role::ensureSafeTrackRoles();
        return Role::all()
            ->filter(fn (Role $role) => in_array($role->name, self::SAFETRACK_ROLES, true))
            ->values();
    }

    protected function assertSafeTrackAccount(User $user): void
    {
        $roleName = (string) $user->role?->name;
        abort_unless(
            in_array($roleName, self::SAFETRACK_ROLES, true),
            404,
            'Account not found or is managed by a different system.'
        );
    }

    protected function assertCanEditAccount(User $actor, User $target): void
    {
        $targetRole = (string) $target->role?->name;
        if ($targetRole === 'Super Admin') {
            abort_unless($actor->isSuperAdmin(), 403, 'Only a Super Admin can manage Super Admin accounts.');
            return;
        }
        abort_unless($actor->isSuperAdmin(), 403, 'You are not authorized to edit this account.');
    }

    protected function rolesAssignableBy(User $actor, bool $enforceStaffLimits = false): Collection
    {
        $roles = $this->safeTrackRoles();
        if ($actor->isSuperAdmin()) {
            if ($enforceStaffLimits) {
                $captainRole = $roles->first(fn (Role $r) => strtolower((string) $r->name) === 'captain');
                $encoderRole = $roles->first(fn (Role $r) => strtolower((string) $r->name) === 'encoder');
                $superAdminRole = $roles->first(fn (Role $r) => strtolower((string) $r->name) === 'super admin');

                $roles = $roles->reject(function (Role $role) use ($captainRole, $encoderRole, $superAdminRole) {
                    if ($captainRole && $role->role_id === $captainRole->role_id) {
                        return User::where('role_id', $captainRole->role_id)->exists();
                    }
                    if ($encoderRole && $role->role_id === $encoderRole->role_id) {
                        return User::where('role_id', $encoderRole->role_id)->exists();
                    }
                    if ($superAdminRole && $role->role_id === $superAdminRole->role_id) {
                        return User::where('role_id', $superAdminRole->role_id)->exists();
                    }
                    return false;
                });
            }
            return $roles->values();
        }
        return $roles->filter(fn (Role $r) => strtolower((string) $r->name) === 'household')->values();
    }

    protected function rolesEditableBy(User $actor, User $target): Collection
    {
        $assignable = $this->rolesAssignableBy($actor, false);
        if ($target->role && !$assignable->contains('role_id', $target->role->role_id)) {
            $assignable->push($target->role);
        }
        return $assignable->values();
    }

    protected function assertHouseholdAssigned(int $roleId, ?string $householdId): void
    {
        $role = Role::find($roleId);
        if (strtolower((string) $role?->name) === 'household' && empty($householdId)) {
            abort(422, 'A household must be selected for Household Resident accounts.');
        }
    }
}
