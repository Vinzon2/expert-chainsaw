<?php

namespace App\Http\Controllers\API\Traits;

use App\Models\Household;
use App\Models\Member;
use App\Models\User;

trait AuthenticatesCandidatesTrait
{
    protected function resolveCandidatesAndActiveMember(string $loginInput): array
    {
        $candidates = User::where('email', $loginInput)
            ->orWhere('username', $loginInput)
            ->orWhere('household_id', $loginInput)
            ->get();

        $hh = Household::where('email', $loginInput)->first();
        if ($hh) {
            $hhUser = User::where('household_id', $hh->household_id)->first();
            if ($hhUser && !$candidates->contains('user_id', $hhUser->user_id)) {
                $candidates->push($hhUser);
            }
        }

        $activeMember = null;
        if (str_starts_with(strtoupper($loginInput), 'HM-')) {
            $member = Member::where('member_id', $loginInput)->first();
            if ($member && !empty($member->household_id)) {
                $hhUser = User::where('household_id', $member->household_id)->first();
                if ($hhUser && !$candidates->contains('user_id', $hhUser->user_id)) {
                    $candidates->push($hhUser);
                }
                $activeMember = $member;
            }
        }

        return [$candidates, $activeMember];
    }
}
