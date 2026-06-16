<?php

namespace Database\Seeders;

use App\Models\Skill;
use Illuminate\Database\Seeder;

class SkillSeeder extends Seeder
{
    private const SKILLS = [
        'Laravel',
        'React',
        'TypeScript',
        'Leadership',
        'Communication',
        'Product Design',
        'AI',
        'Data Analysis',
    ];

    public function run(): void
    {
        foreach (self::SKILLS as $name) {
            Skill::create(['name' => $name]);
        }
    }
}
