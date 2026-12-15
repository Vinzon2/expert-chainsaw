<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Notification extends Model
{
    use HasFactory;

    protected $primaryKey = 'notif_id';
    public $incrementing = false;
    const UPDATED_AT = null;

    protected $fillable = [
        'notif_id',
        'sent_by',
        'title',
        'message',
        'channel',
        'status',
        'target_filter',
        'scheduled_at',
        'last_sent_at',
    ];

    protected $casts = [
        'scheduled_at' => 'datetime',
        'last_sent_at' => 'datetime',
        'created_at'   => 'datetime',
    ];

    protected static function booted(): void
    {
        static::creating(function (Notification $notif) {
            if (empty($notif->notif_id)) {
                $notif->notif_id = (static::max('notif_id') ?? 0) + 1;
            }
        });
    }

    public function getUserIdAttribute(): ?string
    {
        return $this->attributes['sent_by'] ?? $this->attributes['user_id'] ?? null;
    }

    public function setUserIdAttribute(?string $value): void
    {
        $this->attributes['sent_by'] = $value;
    }

    public function getTitleAttribute(): ?string
    {
        return $this->attributes['title'] ?? null;
    }

    public function setTitleAttribute(?string $value): void
    {
        $this->attributes['title'] = $value;
    }

    public function getNotificationChannelAttribute(): ?string
    {
        return $this->attributes['channel'] ?? $this->attributes['notification_channel'] ?? null;
    }

    public function setNotificationChannelAttribute(?string $value): void
    {
        $this->attributes['channel'] = $value;
    }

    public function getNotificationStatusAttribute(): ?string
    {
        return $this->attributes['status'] ?? $this->attributes['notification_status'] ?? null;
    }

    public function setNotificationStatusAttribute(?string $value): void
    {
        $this->attributes['status'] = $value;
    }

    public function user()
    {
        return $this->belongsTo(User::class, 'sent_by', 'user_id');
    }

    public static function forUser($userId)
    {
        return self::where('sent_by', $userId)->latest('created_at')->get();
    }
}
