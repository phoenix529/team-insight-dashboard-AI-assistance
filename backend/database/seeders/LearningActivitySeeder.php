<?php

namespace Database\Seeders;

use App\Models\LearningActivity;
use App\Models\User;
use Illuminate\Database\Seeder;

class LearningActivitySeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $users = User::all();

        foreach ($users as $user) {

            $count = rand(20, 60);

            for ($i = 0; $i < $count; $i++) {

                LearningActivity::create([
                    'user_id' => $user->id,
                    'type' => fake()->randomElement([
                        'course_started',
                        'lesson_completed',
                        'assessment_submitted',
                        'session',
                    ]),
                    'duration_minutes' => rand(5, 120),
                    'occurred_at' => now()->subDays(rand(0, 180)),
                ]);
            }
        }
    }
}
