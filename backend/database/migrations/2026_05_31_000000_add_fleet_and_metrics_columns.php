<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::table('users', function (Blueprint $table): void {
            $table->string('title')->nullable()->after('name');
            $table->enum('status', ['online', 'idle', 'offline'])
                ->default('offline')
                ->after('role');
        });

        Schema::table('agents', function (Blueprint $table): void {
            $table->string('role')->nullable()->after('name');
        });

        Schema::table('enrollments', function (Blueprint $table): void {
            $table->decimal('hours_spent', 6, 2)->default(0)->after('completion_pct');
        });

        // Indexes on columns used for period filtering / point-in-time snapshots.
        Schema::table('learning_activities', function (Blueprint $table): void {
            $table->index('occurred_at');
        });

        Schema::table('skill_assessments', function (Blueprint $table): void {
            $table->index('assessed_at');
        });

        Schema::table('agent_tasks', function (Blueprint $table): void {
            $table->index(['status', 'completed_at']);
        });

        Schema::table('enrollments', function (Blueprint $table): void {
            $table->index('completed_at');
            $table->index('due_date');
        });

        Schema::table('user_preferences', function (Blueprint $table): void {
            $table->unique(['user_id', 'widget']);
        });
    }

    public function down(): void
    {
        Schema::table('users', function (Blueprint $table): void {
            $table->dropColumn(['title', 'status']);
        });

        Schema::table('agents', function (Blueprint $table): void {
            $table->dropColumn('role');
        });

        Schema::table('enrollments', function (Blueprint $table): void {
            $table->dropIndex(['completed_at']);
            $table->dropIndex(['due_date']);
            $table->dropColumn('hours_spent');
        });

        Schema::table('learning_activities', function (Blueprint $table): void {
            $table->dropIndex(['occurred_at']);
        });

        Schema::table('skill_assessments', function (Blueprint $table): void {
            $table->dropIndex(['assessed_at']);
        });

        Schema::table('agent_tasks', function (Blueprint $table): void {
            $table->dropIndex(['status', 'completed_at']);
        });

        Schema::table('user_preferences', function (Blueprint $table): void {
            $table->dropUnique(['user_id', 'widget']);
        });
    }
};
