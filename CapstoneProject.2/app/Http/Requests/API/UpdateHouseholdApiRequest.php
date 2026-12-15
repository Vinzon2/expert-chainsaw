<?php

namespace App\Http\Requests\API;

use App\Models\Household;
use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Http\Exceptions\HttpResponseException;
use Illuminate\Validation\Rule;

class UpdateHouseholdApiRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        $id = $this->route('id') ?? $this->route('household');
        $household = Household::with(['address', 'user'])->find($id);

        return [
            'household_name'    => 'nullable|string|max:100',
            'email'             => [
                'nullable',
                'email',
                'max:150',
                Rule::unique('households', 'email')->ignore($household?->household_id, 'household_id'),
                Rule::unique('users', 'email')->ignore($household?->user?->user_id, 'user_id'),
            ],
            'street'            => 'nullable|string|max:255',
            'purok_sitio'       => [
                'nullable',
                'string',
                'max:150',
                Rule::exists('sitios', 'sitio_name')
                    ->where(fn ($query) => $query->where('barangay_id', $household?->address?->barangay_id)),
            ],
            'full_address'      => 'nullable|string|max:500',
            'contact_number'    => 'nullable|string|max:50',
            'emergency_contact' => 'nullable|string|max:50',
        ];
    }

    public function messages(): array
    {
        return [
            'purok_sitio.exists' => 'The selected sitio is invalid. Please select a valid sitio.',
        ];
    }

    protected function failedValidation(Validator $validator)
    {
        throw new HttpResponseException(
            response()->json([
                'status'  => 'validation_error',
                'message' => 'Validation failed.',
                'errors'  => $validator->errors(),
            ], 422)
        );
    }
}
