<?php

namespace App\Models\Builders;

use Illuminate\Database\Eloquent\Builder;

class LocationQueryBuilder extends Builder
{
    public function __construct($query, protected array $columnMap, protected string $modelClass)
    {
        parent::__construct($query);
    }

    public function select($columns = ['*'])
    {
        $columns = is_array($columns) ? $columns : func_get_args();
        foreach ($columns as &$column) {
            if ($column === 'name') {
                $column = $this->columnMap['name'] . ' as name';
            }
            if ($column === 'code') {
                $column = $this->columnMap['code'] . ' as code';
            }
        }
        return parent::select($columns);
    }

    public function where($column, $operator = null, $value = null, $boolean = 'and')
    {
        if ($column instanceof \Closure) {
            return parent::where($column, null, null, $boolean);
        }

        if (is_array($column)) {
            foreach ($column as $key => $val) {
                $this->where($key, '=', $val, $boolean);
            }
            return $this;
        }

        $mappedCol = is_string($column) ? ($this->columnMap[$column] ?? $column) : $column;

        if (func_num_args() === 2) {
            $value = $operator;
            $operator = '=';
        }

        if ($column === 'name' || $column === ($this->columnMap['name'] ?? null)) {
            if (is_string($value)) {
                $value = ($this->modelClass)::normalizeLocationName($value);
                if ($operator === '=') {
                    $operator = 'like';
                }
            }
        }

        return parent::where($mappedCol, $operator, $value, $boolean);
    }

    public function whereIn($column, $values, $boolean = 'and', $not = false)
    {
        $mappedCol = is_string($column) ? ($this->columnMap[$column] ?? $column) : $column;

        if ($column === 'name' || $column === ($this->columnMap['name'] ?? null)) {
            $modelClass = $this->modelClass;
            $values = collect($values)->map(function ($val) use ($modelClass) {
                return is_string($val) ? $modelClass::normalizeLocationName($val) : $val;
            })->all();
        }

        return parent::whereIn($mappedCol, $values, $boolean, $not);
    }

    public function orderBy($column, $direction = 'asc')
    {
        $mappedCol = is_string($column) ? ($this->columnMap[$column] ?? $column) : $column;
        return parent::orderBy($mappedCol, $direction);
    }
}
