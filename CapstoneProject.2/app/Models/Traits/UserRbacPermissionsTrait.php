<?php

namespace App\Models\Traits;

trait UserRbacPermissionsTrait
{
    public function normalizedRole(): ?string
    {
        return strtolower($this->role?->name ?? $this->attributes['role'] ?? '');
    }

    public function isAdmin(): bool
    {
        return $this->normalizedRole() === 'captain';
    }

    public function isCaptain(): bool
    {
        return $this->normalizedRole() === 'captain';
    }

    public function isEncoder(): bool
    {
        return $this->normalizedRole() === 'encoder';
    }

    public function isSuperAdmin(): bool
    {
        return $this->normalizedRole() === 'super admin';
    }

    public function canDeleteHouseholds(): bool
    {
        return $this->isSuperAdmin();
    }

    public function canArchiveHouseholds(): bool
    {
        return $this->isSuperAdmin();
    }

    public function canManageAccounts(): bool
    {
        return $this->isSuperAdmin();
    }

    public function hasPermission(string $permission): bool
    {
        $perms = [
            'manage_households'   => ['captain', 'super admin', 'encoder'],
            'view_households'     => ['captain', 'super admin', 'encoder'],
            'archive_households'  => ['super admin'],
            'delete_households'   => ['super admin'],
            'manage_accounts'     => ['super admin'],
            'view_reports'        => ['captain', 'super admin'],
            'view_analytics'      => ['captain', 'super admin'],
            'manage_sitios'       => ['captain', 'super admin', 'encoder'],
            'delete_sitios'       => ['super admin'],
            'register_accounts'   => ['super admin'],
        ];

        if (!isset($perms[$permission])) {
            return false;
        }

        return in_array($this->normalizedRole(), $perms[$permission], true);
    }

    public function canManageHouseholds(): bool
    {
        return $this->hasPermission('manage_households');
    }

    public function canViewHouseholds(): bool
    {
        return $this->hasPermission('view_households');
    }

    public function canViewAnalytics(): bool
    {
        return $this->hasPermission('view_analytics');
    }

    public function canViewReports(): bool
    {
        return $this->hasPermission('view_reports');
    }

    public function canManageSitios(): bool
    {
        return $this->hasPermission('manage_sitios');
    }

    public function canDeleteSitios(): bool
    {
        return $this->hasPermission('delete_sitios');
    }
}
