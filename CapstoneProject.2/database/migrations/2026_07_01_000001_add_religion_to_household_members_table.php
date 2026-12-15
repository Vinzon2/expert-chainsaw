<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        if (Schema::hasTable('household_members') && !Schema::hasColumn('household_members', 'religion')) {
            Schema::table('household_members', function (Blueprint $table) {
                $table->string('religion', 100)->nullable()->after('civil_status');
            });
        }
    }

    public function down(): void
    {
        if (Schema::hasTable('household_members') && Schema::hasColumn('household_members', 'religion')) {
            Schema::table('household_members', function (Blueprint $table) {
                $table->dropColumn('religion');
            });
        }
    }
};
