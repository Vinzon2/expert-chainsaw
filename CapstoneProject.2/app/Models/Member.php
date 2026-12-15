<?php

namespace App\Models;

use App\Models\Builders\MemberQueryBuilder;
use App\Models\Traits\MemberAttributes;
use App\Models\Traits\MemberLifecycleTrait;
use App\Models\Traits\MemberVulnerabilityAttributes;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Facades\DB;

class Member extends Model
{
    use SoftDeletes, MemberAttributes, MemberVulnerabilityAttributes, MemberLifecycleTrait;

    public ?bool $tempIsPwd = null;
    public ?bool $tempIsPregnant = null;

    protected $table        = 'household_members';
    public    $timestamps   = false;
    protected $primaryKey   = 'member_id';
    public    $incrementing = false;
    protected $keyType      = 'string';

    protected $fillable = [
        'member_id', 'household_id', 'name',
        'first_name', 'middle_name', 'last_name',
        'birth_date', 'sex', 'gender',
        'relation', 'civil_status', 'religion', 'education_level',
        'occupation', 'special_needs', 'is_graduate',
        'gender_id', 'relationship_id', 'civil_status_id',
        'education_level_id', 'is_pwd', 'is_pregnant',
    ];

    protected $casts = [
        'birth_date'         => 'date',
        'is_pwd'             => 'boolean',
        'is_pregnant'        => 'boolean',
        'is_graduate'        => 'boolean',
        'gender_id'          => 'integer',
        'relationship_id'    => 'integer',
        'civil_status_id'    => 'integer',
        'education_level_id' => 'integer',
    ];

    protected $appends = ['full_name', 'vulnerability', 'is_senior', 'age'];

    protected static function booted(): void
    {
        static::addGlobalScope('hhMembersOnly', function ($builder) {
            $builder->where($builder->getModel()->getTable() . '.household_id', 'like', 'HH%');
        });

        static::creating(function (Member $member) {
            if (empty($member->member_id)) {
                $member->member_id = static::generateMemberId($member->household_id);
            }
            if ($member->tempIsPwd !== null) {
                $member->attributes['is_pwd'] = $member->tempIsPwd ? 1 : 0;
            }
            if ($member->tempIsPregnant !== null) {
                $member->attributes['is_pregnant'] = $member->tempIsPregnant ? 1 : 0;
            }
            $member->normalizeAttributesForSchema();
            $age = $member->age;
            if ($age !== null) {
                $member->attributes['is_senior'] = $age >= 60 ? 1 : 0;
            }
        });

        static::updating(function (Member $member) {
            if ($member->tempIsPwd !== null) {
                $member->attributes['is_pwd'] = $member->tempIsPwd ? 1 : 0;
            }
            if ($member->tempIsPregnant !== null) {
                $member->attributes['is_pregnant'] = $member->tempIsPregnant ? 1 : 0;
            }
            $member->normalizeAttributesForSchema();
            $age = $member->age;
            if ($age !== null) {
                $member->attributes['is_senior'] = $age >= 60 ? 1 : 0;
            }
        });

        static::saved(function (Member $member) {
            $member->syncVulnerabilityGroup('pwd', (bool) ($member->tempIsPwd ?? $member->attributes['is_pwd'] ?? false));
            $member->syncVulnerabilityGroup('pregnant', (bool) ($member->tempIsPregnant ?? $member->attributes['is_pregnant'] ?? false));
            $age = $member->age;
            if ($age !== null) {
                $member->syncVulnerabilityGroup('elderly', $age >= 60);
                $member->syncVulnerabilityGroup('children', $age < 18);
            }
        });

        static::deleting(function (Member $member) {
            $occId = $member->attributes['occupation'] ?? null;
            if ($occId && is_numeric($occId)) {
                try {
                    DB::table('occupations')->where('occuaption_id', $occId)->where('occupation_name', 'Teacher')->delete();
                } catch (\Throwable) {}
            }
        });
    }

    public function household()
    {
        return $this->belongsTo(Household::class, 'household_id', 'household_id');
    }

    public function user()
    {
        return $this->hasOne(User::class, 'member_id', 'member_id');
    }

    public function newEloquentBuilder($query): MemberQueryBuilder
    {
        return new MemberQueryBuilder($query);
    }
}
