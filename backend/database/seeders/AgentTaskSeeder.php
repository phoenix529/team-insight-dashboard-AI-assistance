<?php

namespace Database\Seeders;

use App\Models\Agent;
use App\Models\AgentTask;
use Illuminate\Database\Seeder;

class AgentTaskSeeder extends Seeder
{
    public function run(): void
    {
        foreach (Agent::all() as $agent) {
            $count = rand(40, 120);

            for ($i = 0; $i < $count; $i++) {
                $roll = rand(1, 100);
                $status = $roll <= 80 ? 'completed' : ($roll <= 92 ? 'pending' : 'failed');
                $occurredAt = now()->subDays(rand(0, 180));

                AgentTask::create([
                    'agent_id' => $agent->id,
                    'title' => fake()->sentence(4),
                    'status' => $status,
                    'completed_at' => $status === 'completed' ? $occurredAt : null,
                    'created_at' => $occurredAt,
                    'updated_at' => $occurredAt,
                ]);
            }
        }
    }
}
