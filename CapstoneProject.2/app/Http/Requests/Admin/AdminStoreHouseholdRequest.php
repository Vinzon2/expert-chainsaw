<?php

namespace App\Http\Requests\Admin;

use App\Models\Barangay;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class AdminStoreHouseholdRequest extends FormRequest
{
    public function authorize(): bool
    {
        return auth()->user()?->canManageHouseholds() ?? false;
    }

    public function rules(): array
    {
        $barangay = Barangay::resolveActive() ?? Barangay::firstOrFail();

        return [
            'household_id'      => 'nullable|string|starts_with:HH|max:255|unique:households,household_id',
            'household_code'    => 'nullable|string|max:255',
            'household_name'    => 'required|string|max:255',
            'contact_number'    => 'required|string|max:20',
            'email'             => 'required|email|max:150|unique:households,email|unique:users,email',
            'emergency_contact' => 'required|string|max:50',
            'sitio_id'          => ['required', 'integer', Rule::exists('sitios', 'sitio_id')->where(fn ($query) => $query->where('barangay_id', $barangay->barangay_id))],
            'purok_id'          => ['required', 'integer', Rule::exists('puroks', 'purok_id')->where(fn ($query) => $query->where('sitio_id', $this->input('sitio_id')))],
            'street_address'    => 'nullable|string|max:255',
            'members'           => 'required|array|min:1',
            'members.*.first_name' => 'required|string|max:100',
            'members.*.middle_name' => 'nullable|string|max:100',
            'members.*.last_name' => 'required|string|max:100',
            'members.*.birth_date' => 'required|date|before:today',
            'members.*.sex' => 'required|in:M,F',
            'members.*.relation' => 'nullable|string|max:50',
            'members.*.civil_status' => 'nullable|in:Single,Married,Widowed,Separated',
            'members.*.religion' => 'nullable|string|max:100',
            'members.*.education_level' => 'nullable|in:Elementary,High School,College,Post Graduate',
            'members.*.occupation' => 'nullable|string|max:100',
            'members.*.special_needs' => 'nullable|string|max:255',
            'members.*.is_pwd' => 'nullable|boolean',
            'members.*.is_pregnant' => 'nullable|boolean',
        ];
    }

    public function messages(): array
    {
        return [
            'household_id.starts_with' => 'The household ID must start with the "HH" prefix.',
            'household_id.unique' => 'This record already exists. Please check the information and try again.',
            'household_code.unique' => 'This record already exists. Please check the information and try again.',
            'members.required' => 'Add at least one household member before saving.',
            'members.min' => 'Add at least one household member before saving.',
        ];
    }
}
