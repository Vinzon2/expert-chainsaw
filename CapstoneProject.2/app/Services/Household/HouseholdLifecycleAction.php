<?php

namespace App\Services\Household;

use App\Models\Household;
use App\Models\Member;
use App\Models\User;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Schema;

class HouseholdLifecycleAction
{
    public function archive(Household $household): void
    {
        $id = $household->household_id;
        DB::transaction(function () use ($household, $id) {
            $household->delete();
            Member::where('household_id', $id)->delete();
            User::where('household_id', $id)->update(['is_active' => false]);
        });
    }

    public function restore(string $id): Household
    {
        $household = Household::onlyTrashed()->where('household_id', $id)->firstOrFail();
        DB::transaction(function () use ($household, $id) {
            $household->restore();
            Member::onlyTrashed()->where('household_id', $id)->restore();
            User::where('household_id', $id)->update(['is_active' => true]);
        });
        return $household;
    }

    public function forceDelete(string $id): void
    {
        $household = Household::withTrashed()->where('household_id', $id)->firstOrFail();
        DB::transaction(function () use ($household, $id) {
            $memberIds = DB::table('household_members')->where('household_id', $id)->pluck('member_id')->all();
            $userIds = DB::table('users')->where('household_id', $id)->pluck('user_id')->all();

            // 1. Clean up member-level RESTRICT/NO ACTION child rows from shared subsystem tables
            if (!empty($memberIds)) {
                foreach (['member_disaster_statuses', 'responder_check_ins'] as $table) {
                    if (Schema::hasTable($table) && Schema::hasColumn($table, 'member_id')) {
                        DB::table($table)->whereIn('member_id', $memberIds)->delete();
                    }
                }
                if (Schema::hasTable('member_status_logs')) {
                    if (Schema::hasColumn('member_status_logs', 'member_id')) {
                        DB::table('member_status_logs')->whereIn('member_id', $memberIds)->delete();
                    }
                    if (Schema::hasColumn('member_status_logs', 'reported_by_member_id')) {
                        DB::table('member_status_logs')->whereIn('reported_by_member_id', $memberIds)->delete();
                    }
                }
            }

            // 2. Clean up user-level RESTRICT/NO ACTION child rows from shared subsystem tables
            if (!empty($userIds)) {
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
                    if (Schema::hasTable($table) && Schema::hasColumn($table, $column)) {
                        DB::table($table)->whereIn($column, $userIds)->delete();
                    }
                }
            }

            // 3. Clean up household-level RESTRICT/NO ACTION child rows from shared subsystem tables
            $householdRestrictTables = [
                'household_disasters',
                'household_geographic_classifications',
                'household_mobile_notifications',
                'member_disaster_statuses',
                'member_status_logs',
                'password_reset_requests',
                'rescue_criteria_contact_baselines',
            ];
            foreach ($householdRestrictTables as $table) {
                if (Schema::hasTable($table) && Schema::hasColumn($table, 'household_id')) {
                    DB::table($table)->where('household_id', $id)->delete();
                }
            }

            // 4. Permanently delete members, user accounts, and the household record
            User::where('household_id', $id)->delete();
            Member::withTrashed()->where('household_id', $id)->forceDelete();
            $household->forceDelete();
        });
    }
}
