<?php

namespace App\Http\Requests\Admin;

use App\Http\Controllers\Admin\Traits\AccountRbacRulesTrait;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class AdminUpdateAccountRequest extends FormRequest
{
    use AccountRbacRulesTrait;

    public function authorize(): bool
    {
        return auth()->user()?->canManageAccounts() ?? false;
    }

    public function rules(): array
    {
        $user = $this->route('user');
        $actor = auth()->user();
        $editableRoleIds = $this->rolesEditableBy($actor, $user)->pluck('role_id')->all();

        return [
            'name'           => 'required|string|max:255',
            'username'       => ['required', 'string', 'max:100', Rule::unique('users', 'username')->ignore($user->user_id, 'user_id')],
            'email'          => ['required', 'email', 'max:255', Rule::unique('users', 'email')->ignore($user->user_id, 'user_id')],
            'contact_number' => 'nullable|string|max:20',
            'role_id'        => ['required', 'integer', 'exists:roles,role_id', Rule::in($editableRoleIds)],
            'household_id'   => [
                'nullable',
                'string',
                'starts_with:HH',
                'exists:households,household_id',
                Rule::unique('users', 'household_id')->ignore($user->user_id, 'user_id'),
            ],
            'password'       => 'nullable|string|min:8|confirmed',
        ];
    }
}
