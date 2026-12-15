<?php

namespace App\Models;

use App\Models\Traits\UserRbacPermissionsTrait;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Illuminate\Support\Str;
use Laravel\Sanctum\HasApiTokens;

class User extends Authenticatable
{
    use HasApiTokens, HasFactory, Notifiable, UserRbacPermissionsTrait;

    protected $primaryKey = 'user_id';
    protected $keyType = 'string';
    public $incrementing = false;

    protected $fillable = [
        'user_id',
        'name',
        'first_name',
        'last_name',
        'username',
        'contact_number',
        'is_active',
        'email',
        'password',
        'role_id',
        'household_id',
        'member_id',
        'must_change_password',
        'temp_password',
    ];

    protected static function booted(): void
    {
        static::creating(function (User $user) {
            $user->user_id ??= (string) Str::uuid();
        });
    }

    protected $hidden = [
        'password',
        'temp_password',
        'remember_token',
    ];

    protected $casts = [
        'password'             => 'hashed',
        'must_change_password' => 'boolean',
        'is_active'            => 'boolean',
        'role_id'              => 'integer',
    ];

    public function getNameAttribute(): ?string
    {
        $firstName = $this->attributes['first_name'] ?? '';
        $lastName = $this->attributes['last_name'] ?? '';
        $fullName = trim($firstName . ' ' . $lastName);
        return $fullName !== '' ? $fullName : ($this->attributes['username'] ?? null);
    }

    public function setNameAttribute(?string $value): void
    {
        if (config('database.default') === 'sqlite') {
            $this->attributes['name'] = $value;
            return;
        }
        $parts = explode(' ', trim((string) $value), 2);
        $this->attributes['first_name'] = $parts[0] ?? '';
        $this->attributes['last_name'] = $parts[1] ?? '';
    }

    public function getIdAttribute(): ?string
    {
        return $this->attributes['user_id'] ?? null;
    }

    public function getUserIdAttribute(): ?string
    {
        return $this->attributes['user_id'] ?? null;
    }

    public function role()
    {
        return $this->belongsTo(Role::class, 'role_id', 'role_id');
    }

    public function household()
    {
        return $this->belongsTo(Household::class, 'household_id', 'household_id');
    }

    public function member()
    {
        return $this->belongsTo(Member::class, 'member_id', 'member_id');
    }
}
