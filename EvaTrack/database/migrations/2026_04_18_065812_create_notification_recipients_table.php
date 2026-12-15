<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    protected $connection = 'mysql_v2';

    public function up(): void
    {
        Schema::connection($this->connection)->create('notification_recipients', function (Blueprint $table) {
            $table->id();
            $table->foreignId('notification_id')->nullable()->constrained('notifications', 'notif_id')->onDelete('cascade');
            $table->string('household_id', 255)->nullable();
            $table->dateTime('read_at')->nullable();
            $table->dateTime('acknowledged_at')->nullable();

            $table->foreign('household_id')
                  ->references('household_id')
                  ->on('households')
                  ->onDelete('cascade');
        });
    }

    public function down(): void
    {
        Schema::connection($this->connection)->dropIfExists('notification_recipients');
    }
};