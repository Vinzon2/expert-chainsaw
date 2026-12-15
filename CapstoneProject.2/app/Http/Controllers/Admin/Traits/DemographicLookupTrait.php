<?php

namespace App\Http\Controllers\Admin\Traits;

use Illuminate\Support\Facades\DB;

trait DemographicLookupTrait
{
    protected function getDemographicLookupData(): array
    {
        return [
            'genders'         => DB::table('genders')->get(),
            'civilStatuses'   => DB::table('civil_statuses')->get(),
            'educationLevels' => DB::table('education_levels')->get(),
            'relationships'   => DB::table('relationships')->where('is_active', 1)->orderBy('sort_order')->orderBy('relationship_label')->get(),
        ];
    }
}
