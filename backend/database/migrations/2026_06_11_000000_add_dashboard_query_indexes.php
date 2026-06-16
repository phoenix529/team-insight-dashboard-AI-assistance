<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Dashboard widgets filter by team membership (user_id/agent_id IN ...)
     * plus a timestamp window, so membership leads each composite index.
     */
    public function up(): void
    {
        Schema::table('learning_activities', function (Blueprint $table): void {
            $table->index(['user_id', 'occurred_at']);
        });

        Schema::table('skill_assessments', function (Blueprint $table): void {
            $table->index(['user_id', 'assessed_at']);
        });

        Schema::table('agent_tasks', function (Blueprint $table): void {
            $table->index(['agent_id', 'completed_at']);
        });

        Schema::table('enrollments', function (Blueprint $table): void {
            // Serves the trending widget (enrolments per course within the window).
            $table->index(['course_id', 'created_at']);

            // One enrolment per user per course. The backing unique index is
            // user_id-led, so it also serves the per-user enrolment filters.
            $table->unique(['user_id', 'course_id']);
        });
    }

    public function down(): void
    {
        Schema::table('enrollments', function (Blueprint $table): void {
            $table->dropUnique(['user_id', 'course_id']);
            $table->dropIndex(['course_id', 'created_at']);
        });

        Schema::table('agent_tasks', function (Blueprint $table): void {
            $table->dropIndex(['agent_id', 'completed_at']);
        });

        Schema::table('skill_assessments', function (Blueprint $table): void {
            $table->dropIndex(['user_id', 'assessed_at']);
        });

        Schema::table('learning_activities', function (Blueprint $table): void {
            $table->dropIndex(['user_id', 'occurred_at']);
        });
    }
};
