<?php

namespace Database\Seeders;

use App\Models\Course;
use App\Models\Enrollment;
use App\Models\User;
use Illuminate\Database\Seeder;

class EnrollmentSeeder extends Seeder
{
    public function run(): void
    {
        $users = User::all();
        $courses = Course::all();

        foreach ($users as $user) {
            foreach ($courses->random(rand(3, 7)) as $course) {
                $completion = rand(0, 100);
                $isComplete = $completion === 100;

                // Spread created_at over the last 6 months so every period
                // window has data.
                $createdAt = now()->subDays(rand(0, 180));

                // ~25% of incomplete enrolments get a past due_date so the
                // overdue KPI and compliance insight are non-zero.
                $overdue = ! $isComplete && rand(1, 100) <= 25;

                Enrollment::create([
                    'user_id' => $user->id,
                    'course_id' => $course->id,
                    'completed_lessons' => (int) round($course->total_lessons * $completion / 100),
                    'completion_pct' => $completion,
                    'hours_spent' => round($course->total_lessons * (rand(40, 90) / 100), 2),
                    'completed_at' => $isComplete ? $createdAt->copy()->addDays(rand(1, 30)) : null,
                    'due_date' => $overdue
                        ? now()->subDays(rand(1, 60))
                        : now()->addDays(rand(1, 90)),
                    'created_at' => $createdAt,
                    'updated_at' => $createdAt,
                ]);
            }
        }
    }
}
