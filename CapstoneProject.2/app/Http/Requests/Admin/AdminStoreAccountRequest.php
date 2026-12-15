<?php

namespace App\Http\Requests\Admin;

use App\Http\Controllers\Admin\Traits\AccountRbacRulesTrait;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class AdminStoreAccountRequest extends FormRequest
{
    use AccountRbacRulesTrait;

    public function authorize(): bool
    {
        return auth()->user()?->canManageAccounts() ?? false;
    }

    public function rules(): array
    {
        $actor = auth()->user();
        $assignableRoleIds = $this->rolesAssignableBy($actor, true)->pluck('role_id')->all();

        return [
            'name'           => 'required|string|max:255',
            'username'       => 'required|string|max:100|unique:users,username',
            'email'          => 'required|email|max:255|unique:users,email',
            'contact_number' => 'nullable|string|max:20',
            'role_id'        => ['required', 'integer', 'exists:roles,role_id', Rule::in($assignableRoleIds)],
            'household_id'   => ['nullable', 'string', 'starts_with:HH', 'exists:households,household_id', Rule::unique('users', 'household_id')],
            'password'       => 'required|string|min:8|confirmed',
        ];
    }

    public function messages(): array
    {
        return [
            'role_id.in' => 'Creating an additional account for this role is not permitted. The system only permits one Super Admin, one Barangay Captain, and one Data Encoder account.',
            'household_id.starts_with' => 'The household ID must start with the "HH" prefix.',
            'household_id.unique' => 'A user account is already assigned to this household.',
        ];
    }
}
