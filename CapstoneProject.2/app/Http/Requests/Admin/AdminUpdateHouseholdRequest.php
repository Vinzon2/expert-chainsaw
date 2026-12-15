<?php

namespace App\Http\Requests\Admin;

use App\Models\Barangay;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class AdminUpdateHouseholdRequest extends FormRequest
{
    public function authorize(): bool
    {
        return auth()->user()?->canManageHouseholds() ?? false;
    }

    public function rules(): array
    {
        $household = $this->route('household');
        $activeBarangay = Barangay::resolveActive() ?? Barangay::firstOrFail();
        $barangayId = $household->address?->barangay_id ?? $activeBarangay->barangay_id;

        return [
            'household_name'    => 'nullable|string|max:255',
            'contact_number'    => 'nullable|string|max:20',
            'email'             => [
                'nullable',
                'email',
                'max:150',
                Rule::unique('households', 'email')->ignore($household->household_id, 'household_id'),
                Rule::unique('users', 'email')->where(fn ($query) => $query->where('user_id', '<>', $household->user?->user_id ?? '')),
            ],
            'emergency_contact' => 'nullable|string|max:50',
            'sitio_id'          => ['nullable', 'integer', Rule::exists('sitios', 'sitio_id')->where(fn ($query) => $query->where('barangay_id', $barangayId))],
            'purok_id'          => ['nullable', 'integer', Rule::exists('puroks', 'purok_id')->where(fn ($query) => $query->where('sitio_id', $this->input('sitio_id')))],
            'street_address'    => 'nullable|string|max:255',
        ];
    }
}
