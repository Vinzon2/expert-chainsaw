<?php

namespace App\Http\Requests\API;

use App\Models\Member;
use Illuminate\Contracts\Validation\Validator;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Http\Exceptions\HttpResponseException;
use Illuminate\Validation\ValidationException;

class UpdateMemberApiRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        return [
            'first_name'      => 'sometimes|required|string|max:100',
            'middle_name'     => 'nullable|string|max:100',
            'last_name'       => 'sometimes|required|string|max:100',
            'birth_date'      => 'sometimes|required|date|before:today',
            'sex'             => 'sometimes|required|in:M,F',
            'civil_status'    => 'nullable|string|max:50',
            'education_level' => 'nullable|string|max:100',
            'occupation'      => 'nullable|string|max:100',
            'profession'      => 'nullable|string|max:100',
            'is_pwd'          => 'nullable|boolean',
            'is_pregnant'     => 'nullable|boolean',
        ];
    }

    protected function passedValidation(): void
    {
        $id = $this->route('id') ?? $this->route('member');
        $member = Member::find($id);
        $sex = $this->input('sex', $member?->sex);

        if ($sex === 'M' && $this->boolean('is_pregnant')) {
            throw ValidationException::withMessages([
                'is_pregnant' => 'A male resident cannot be marked as pregnant.',
            ]);
        }
    }

    protected function failedValidation(Validator $validator): void
    {
        throw new HttpResponseException(
            response()->json([
                'status'  => 'validation_error',
                'errors'  => $validator->errors(),
            ], 422)
        );
    }
}
