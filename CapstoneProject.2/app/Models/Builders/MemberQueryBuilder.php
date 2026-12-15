<?php

namespace App\Models\Builders;

use App\Models\Builders\Traits\MemberLookupFilterTrait;
use Illuminate\Database\Eloquent\Builder;

class MemberQueryBuilder extends Builder
{
    use MemberLookupFilterTrait;

    public function whereRaw($sql, $bindings = [], $boolean = 'and')
    {
        if (preg_match('/LOWER\(sex\)\s+IN\s+\(\'m\'\s*,\s*\'male\'\)/i', $sql)) {
            return $this->where('gender_id', 1, null, $boolean);
        }
        if (preg_match('/LOWER\(sex\)\s+IN\s+\(\'f\'\s*,\s*\'female\'\)/i', $sql)) {
            return $this->where('gender_id', 2, null, $boolean);
        }
        return parent::whereRaw($sql, $bindings, $boolean);
    }

    public function where($column, $operator = null, $value = null, $boolean = 'and')
    {
        if (is_array($column)) {
            foreach ($column as $key => $val) {
                $this->where($key, '=', $val, $boolean);
            }
            return $this;
        }

        if (func_num_args() === 2) {
            $value    = $operator;
            $operator = '=';
        }

        return match ($column) {
            'is_pwd'           => $this->applyVulnerabilityFilter('pwd', $operator, $value, $boolean),
            'is_pregnant'      => $this->applyVulnerabilityFilter('pregnant', $operator, $value, $boolean),
            'is_senior'        => $this->applySeniorFilter($operator, $value, $boolean),
            'age'              => $this->applyAgeFilter($operator, $value, $boolean),
            'sex'              => $this->applySexFilter($operator, $value, $boolean),
            'relation'         => $this->applyRelationFilter($operator, $value, $boolean),
            'civil_status'     => $this->applyCivilStatusFilter($operator, $value, $boolean),
            'education_level'  => $this->applyEducationLevelFilter($operator, $value, $boolean),
            default            => parent::where($column, $operator, $value, $boolean),
        };
    }
}
