<?php

namespace App\Http\Requests\Admin;

use Illuminate\Foundation\Http\FormRequest;

class AdminSaveResidentRequest extends FormRequest
{
    public function authorize(): bool
    {
        return auth()->user()?->canManageHouseholds() ?? false;
    }

    public function rules(): array
    {
        return [
            'first_name'      => 'required|string|max:100',
            'middle_name'     => 'nullable|string|max:100',
            'last_name'       => 'required|string|max:100',
            'birth_date'      => 'nullable|date|before:today',
            'sex'             => 'required|in:M,F',
            'relation'        => 'required|string|max:50',
            'civil_status'    => 'required|string|max:50',
            'religion'        => 'nullable|string|max:100',
            'education_level' => 'nullable|string|max:100',
            'occupation'      => 'nullable|string|max:100',
            'is_pwd'          => 'boolean',
            'is_pregnant'     => 'boolean',
            'special_needs'   => 'nullable|string|max:255',
        ];
    }

    public function withValidator($validator)
    {
        $validator->after(function ($validator) {
            if ($this->input('sex') === 'M' && $this->boolean('is_pregnant')) {
                $validator->errors()->add('is_pregnant', 'A male resident cannot be marked as pregnant.');
            }
        });
    }
}
