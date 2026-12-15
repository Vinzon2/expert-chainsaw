<?php

namespace App\Http\Requests\Admin;

use Illuminate\Foundation\Http\FormRequest;

class StoreNotificationRequest extends FormRequest
{
    public function authorize(): bool
    {
        return auth()->check();
    }

    public function rules(): array
    {
        return [
            'recipient_type'       => 'required|in:user,role,all',
            'user_id'              => 'nullable|required_if:recipient_type,user|exists:users,user_id',
            'role_id'              => 'nullable|required_if:recipient_type,role|exists:roles,role_id',
            'title'                => 'required|string|max:255',
            'message'              => 'required|string|max:1000',
            'notification_channel' => 'required|in:email,sms,push,in-app',
            'severity_level'       => 'required|in:low,medium,high,critical',
        ];
    }
}
