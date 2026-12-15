<?php

namespace App\Mail;

use App\Models\Household;
use App\Models\User;
use Illuminate\Bus\Queueable;
use Illuminate\Mail\Mailable;
use Illuminate\Mail\Mailables\Content;
use Illuminate\Mail\Mailables\Envelope;
use Illuminate\Queue\SerializesModels;

class TemporaryPasswordMail extends Mailable
{
    use Queueable, SerializesModels;

    public function __construct(
        public readonly User $user,
        public readonly Household $household,
        public readonly string $tempPassword,
        public readonly string $loginUrl,
        public readonly mixed $members = []
    ) {}

    public function envelope(): Envelope
    {
        return new Envelope(
            subject: 'SafeTrack - Your Temporary Household Account Credentials',
        );
    }

    public function content(): Content
    {
        return new Content(
            view: 'emails.temporary_password',
        );
    }

    public function attachments(): array
    {
        return [];
    }
}
