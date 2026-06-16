<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Laravel\Sanctum\Sanctum;
use Tests\Support\MakesTeamData;
use Tests\TestCase;

class PreferenceTest extends TestCase
{
    use MakesTeamData;
    use RefreshDatabase;

    public function test_a_chart_preference_is_persisted_and_returned(): void
    {
        $manager = $this->makeManager($this->makeTeam());
        Sanctum::actingAs($manager);

        $this->putJson('/api/v1/preferences/learning_activity', ['view_type' => 'line'])
            ->assertOk()
            ->assertJsonPath('data.view_type', 'line');

        $this->getJson('/api/v1/preferences')
            ->assertOk()
            ->assertJsonPath('data.learning_activity', 'line');

        $this->assertDatabaseHas('user_preferences', [
            'user_id' => $manager->id,
            'widget' => 'learning_activity',
            'view_type' => 'line',
        ]);
    }

    public function test_updating_the_same_widget_replaces_the_value(): void
    {
        $manager = $this->makeManager($this->makeTeam());
        Sanctum::actingAs($manager);

        $this->putJson('/api/v1/preferences/skill_coverage', ['view_type' => 'pie']);
        $this->putJson('/api/v1/preferences/skill_coverage', ['view_type' => 'bar'])->assertOk();

        $this->assertDatabaseCount('user_preferences', 1);
        $this->getJson('/api/v1/preferences')->assertJsonPath('data.skill_coverage', 'bar');
    }

    public function test_invalid_view_type_is_rejected(): void
    {
        $manager = $this->makeManager($this->makeTeam());
        Sanctum::actingAs($manager);

        $this->putJson('/api/v1/preferences/learning_activity', ['view_type' => 'spaghetti'])
            ->assertStatus(422)
            ->assertJsonValidationErrors(['view_type']);
    }

    public function test_an_unknown_widget_is_rejected(): void
    {
        $manager = $this->makeManager($this->makeTeam());
        Sanctum::actingAs($manager);

        $this->putJson('/api/v1/preferences/not_a_widget', ['view_type' => 'line'])
            ->assertStatus(422)
            ->assertJsonValidationErrors(['widget']);
    }

    public function test_preferences_require_authentication(): void
    {
        $this->getJson('/api/v1/preferences')->assertUnauthorized();
    }
}
