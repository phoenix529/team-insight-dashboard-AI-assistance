<?php

namespace Database\Seeders;

use App\Models\User;
use Illuminate\Database\Seeder;

class UserSeeder extends Seeder
{
    private const TITLES = [
        'Frontend Engineer',
        'Backend Engineer',
        'Product Designer',
        'Data Analyst',
        'QA Engineer',
        'Engineering Manager',
        'Support Specialist',
        'Technical Writer',
    ];

    private const STATUSES = ['online', 'idle', 'offline'];

    public function run(): void
    {
        User::factory()->create([
            'name' => 'Manager User',
            'title' => 'L&D Manager',
            'email' => 'manager@example.com',
            'role' => 'manager',
            'status' => 'online',
            'team_id' => 1,
        ]);

        User::factory(60)
            ->create([
                'role' => 'member',
            ])
            ->each(function (User $user): void {
                $user->update([
                    'team_id' => rand(1, 3),
                    'title' => fake()->randomElement(self::TITLES),
                    'status' => fake()->randomElement(self::STATUSES),
                ]);
            });
    }
}
