<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\PreferenceRequest;
use App\Models\User;
use App\Models\UserPreference;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Validation\ValidationException;

class PreferenceController extends Controller
{
    /**
     * Widgets whose chart-type preference may be persisted. Keeps the
     * user_preferences table from accumulating arbitrary keys.
     *
     * @var list<string>
     */
    private const WIDGETS = [
        'learning_activity',
        'skill_coverage',
        'completion_rate',
        'trending_content',
    ];

    /**
     * Chart-type preferences keyed by widget name.
     */
    public function index(Request $request): JsonResponse
    {
        /** @var User $user */
        $user = $request->user();

        $preferences = $user->preferences()
            ->pluck('view_type', 'widget');

        return response()->json(['data' => $preferences]);
    }

    public function update(PreferenceRequest $request, string $widget): JsonResponse
    {
        if (! in_array($widget, self::WIDGETS, true)) {
            throw ValidationException::withMessages([
                'widget' => ['Unknown widget.'],
            ]);
        }

        /** @var User $user */
        $user = $request->user();

        $preference = UserPreference::updateOrCreate(
            ['user_id' => $user->id, 'widget' => $widget],
            ['view_type' => $request->validated('view_type')],
        );

        return response()->json([
            'data' => [
                'widget' => $preference->widget,
                'view_type' => $preference->view_type,
            ],
        ]);
    }
}
