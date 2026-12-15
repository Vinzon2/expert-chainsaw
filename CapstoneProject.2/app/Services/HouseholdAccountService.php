<?php

namespace App\Services;

use App\Mail\TemporaryPasswordMail;
use App\Models\Household;
use App\Models\Role;
use App\Models\User;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Str;

/**
 * HouseholdAccountService
 *
 * Single responsibility: strictly provisions ONE user account per household
 * in compliance with the system's 1:1 architecture (1 Household = 1 User Account).
 *
 * All family members log in using this single household account and then
 * select their individual member profile (e.g. HM-8560-1, HM-8560-2) in the app.
 *
 * Automatically sends the account credentials and family member roster
 * to the registered email address upon creation.
 */
class HouseholdAccountService
{
    private static ?Role $cachedHouseholdRole = null;

    /**
     * Provision the single user account for the given household.
     */
    public function provision(
        Household $household,
        ?string   $preferredEmail   = null,
        ?string   $householdHeadName = null
    ): ?array {
        $existing = User::where('household_id', $household->household_id)->first();
        if ($existing) {
            return ['user' => $existing, 'password' => $existing->temp_password ?? ''];
        }

        $householdRole = $this->resolveHouseholdRole();
        if (!$householdRole) {
            \Log::warning("HouseholdAccountService: 'Household' role not found — account not created for {$household->household_id}");
            return null;
        }

        $base     = Str::slug($household->household_id ?? ('hh-' . Str::random(6)), '_');
        $username = $base;
        $counter  = 1;
        while (User::where('username', $username)->exists()) {
            $username = $base . '_' . $counter++;
        }

        $cleanPreferred = trim((string) $preferredEmail);
        $cleanHhEmail   = trim((string) $household->email);
        $recipientEmail = null;
        $isRealEmail    = false;

        if ($cleanPreferred !== '' && filter_var($cleanPreferred, FILTER_VALIDATE_EMAIL)) {
            $recipientEmail = $cleanPreferred;
            $isRealEmail    = true;
        } elseif ($cleanHhEmail !== '' && filter_var($cleanHhEmail, FILTER_VALIDATE_EMAIL)) {
            $recipientEmail = $cleanHhEmail;
            $isRealEmail    = true;
        }

        if ($recipientEmail && User::where('email', $recipientEmail)->exists()) {
            \Log::warning("HouseholdAccountService: Email '{$recipientEmail}' is already registered to another user. Generating fallback login email.");
            $email = null;
        } else {
            $email = $recipientEmail;
        }

        if (empty($email)) {
            $safeCode = Str::lower(preg_replace('/[^a-z0-9]/i', '', (string) $household->household_id));
            $email    = $safeCode . Str::lower(Str::random(4)) . '@safetrack.local';
        }

        $name = $householdHeadName ?: ($household->household_name ?: ('Household ' . $household->household_id));
        $tempPassword = Str::upper(Str::random(6)) . random_int(10, 99) . Str::lower(Str::random(4));

        $user = User::create([
            'name'                 => $name,
            'username'             => $username,
            'email'                => $email,
            'contact_number'       => $household->contact_number,
            'password'             => Hash::make($tempPassword),
            'role_id'              => $householdRole->role_id,
            'household_id'         => $household->household_id,
            'is_active'            => true,
            'must_change_password' => true,
            'temp_password'        => $tempPassword,
        ]);

        \Log::info("HouseholdAccountService: provisioned single account '{$username}' for household {$household->household_id}");

        $lowerRecipient = strtolower((string) $recipientEmail);
        if ($isRealEmail && $recipientEmail && !str_ends_with($lowerRecipient, '@safetrack.local') && !str_ends_with($lowerRecipient, '@example.com')) {
            $members = $household->members()->get();
            $this->sendTemporaryPasswordEmail($user, $household, $tempPassword, $recipientEmail, $members);
        }

        return ['user' => $user, 'password' => $tempPassword];
    }

    /**
     * Send temporary password notification email to the provided account email.
     */
    protected function sendTemporaryPasswordEmail(
        User $user,
        Household $household,
        string $tempPassword,
        string $recipientEmail,
        mixed $members = []
    ): void {
        try {
            $loginUrl = url('/login');
            Mail::to($recipientEmail)->send(new TemporaryPasswordMail($user, $household, $tempPassword, $loginUrl, $members));
            \Log::info("HouseholdAccountService: Successfully sent credentials email to {$recipientEmail} for household {$household->household_id}");
        } catch (\Throwable $e) {
            \Log::error("HouseholdAccountService: Could not send temporary password email to {$recipientEmail}: " . $e->getMessage(), [
                'exception' => $e
            ]);
        }
    }

    /**
     * Helper to resolve the Household role.
     */
    protected function resolveHouseholdRole(): ?Role
    {
        if (static::$cachedHouseholdRole !== null) {
            return static::$cachedHouseholdRole;
        }
        Role::ensureSafeTrackRoles();
        static::$cachedHouseholdRole = Role::whereRaw('LOWER(role_key) = ?', ['household'])
            ->orWhereRaw('LOWER(role_key) = ?', ['household_resident'])
            ->orWhereRaw('LOWER(role_name) = ?', ['household'])
            ->orWhereRaw('LOWER(role_name) = ?', ['household resident'])
            ->first();
        return static::$cachedHouseholdRole;
    }
}
