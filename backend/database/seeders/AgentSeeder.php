<?php

namespace Database\Seeders;

use App\Models\Agent;
use App\Models\Team;
use Illuminate\Database\Seeder;

class AgentSeeder extends Seeder
{
    private const ROLES = [
        'Code Review Bot',
        'Content Curator',
        'Compliance Auditor',
        'Onboarding Assistant',
        'Analytics Agent',
    ];

    private const STATUSES = ['online', 'idle', 'offline'];

    public function run(): void
    {
        $teamIds = Team::query()->pluck('id')->all();
        $index = 0;

        // Guarantee every team has at least two agents.
        foreach ($teamIds as $teamId) {
            foreach (range(1, 2) as $n) {
                Agent::create([
                    'team_id' => $teamId,
                    'name' => 'AI Agent '.(++$index),
                    'role' => self::ROLES[($index - 1) % count(self::ROLES)],
                    'status' => fake()->randomElement(self::STATUSES),
                ]);
            }
        }
    }
}
