<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::table('booking_enrollments', function (Blueprint $table) {
            $table->string('schedule_type')->nullable()->after('date_booked');
            $table->string('session_name')->nullable()->after('schedule_type');
            $table->foreignId('instructor_id')->nullable()->after('session_name')->constrained('users')->nullOnDelete();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::table('booking_enrollments', function (Blueprint $table) {
            $table->dropForeign(['instructor_id']);
            $table->dropColumn(['schedule_type', 'session_name', 'instructor_id']);
        });
    }
};
