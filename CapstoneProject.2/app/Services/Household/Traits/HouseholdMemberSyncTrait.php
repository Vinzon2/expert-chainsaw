<?php

namespace App\Services\Household\Traits;

use App\Models\Household;
use App\Models\Member;
use App\Models\User;
use App\Services\MemberDataBuilder;

trait HouseholdMemberSyncTrait
{
    protected function collectMembers(array $data): array
    {
        $members = [];

        if (!empty($data['head_first_name']) && !empty($data['head_last_name'])) {
            $members[] = [
                'first_name'      => $data['head_first_name'],
                'middle_name'     => $data['head_middle_name'] ?? null,
                'last_name'       => $data['head_last_name'],
                'birth_date'      => $data['head_birth_date'] ?? null,
                'sex'             => $data['head_sex'] ?? 'M',
                'relation'        => 'Head',
                'civil_status'    => $data['head_civil_status'] ?? null,
                'education_level' => $data['head_education_level'] ?? null,
                'occupation'      => $data['head_occupation'] ?? null,
                'is_pwd'          => $data['head_is_pwd'] ?? false,
                'is_pregnant'     => $data['head_is_pregnant'] ?? false,
            ];
        }

        foreach ($data['members'] ?? [] as $m) {
            if (!empty($m['first_name']) && !empty($m['last_name'])) {
                $members[] = $m;
            }
        }

        return $members;
    }

    protected function syncMembers(Household $household, array $members): array
    {
        $keptIds = [];

        foreach ($members as $memberData) {
            if (empty($memberData['first_name']) || empty($memberData['last_name'])) continue;

            $built = MemberDataBuilder::build($memberData, $household->household_id);

            if (!empty($memberData['member_id'])) {
                $member = Member::find($memberData['member_id']);
                if ($member && $member->household_id === $household->household_id) {
                    $member->update($built);
                    $keptIds[] = $member->member_id;
                }
            } else {
                $keptIds[] = Member::create($built)->member_id;
            }
        }

        $toDelete = array_diff(
            $household->members()->pluck('member_id')->toArray(),
            $keptIds
        );
        if (!empty($toDelete)) {
            User::whereIn('member_id', $toDelete)->delete();
            Member::whereIn('member_id', $toDelete)->delete();
        }

        return $keptIds;
    }
}
