<?php

namespace Database\Seeders;

use App\Models\Skill;
use App\Models\SkillAssessment;
use App\Models\User;
use Illuminate\Database\Seeder;

class SkillAssessmentSeeder extends Seeder
{
    public function run(): void
    {
        $skillIds = Skill::query()->pluck('id')->all();

        if ($skillIds === []) {
            return;
        }

        foreach (User::all() as $user) {
            $assessments = rand(4, 12);

            for ($i = 0; $i < $assessments; $i++) {
                SkillAssessment::create([
                    'user_id' => $user->id,
                    'skill_id' => fake()->randomElement($skillIds),
                    'score' => rand(35, 100),
                    'assessed_at' => now()->subDays(rand(0, 180)),
                ]);
            }
        }
    }
}
