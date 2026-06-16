<?php

namespace App\Http\Controllers\Api;

use App\Http\Controllers\Controller;
use App\Http\Requests\AssistantChatRequest;
use App\Services\LlmChatService;
use Illuminate\Http\JsonResponse;
use Illuminate\Support\Facades\Log;
use Throwable;

class AssistantController extends Controller
{
    public function chat(AssistantChatRequest $request, LlmChatService $llmChatService): JsonResponse
    {
        $validated = $request->validated();

        $history = collect($validated['history'] ?? [])
            ->map(fn ($item) => [
                'role' => (string) data_get($item, 'role'),
                'content' => (string) data_get($item, 'content'),
            ])
            ->values()
            ->all();

        $messages = [
            ...$history,
            [
                'role' => 'user',
                'content' => (string) $validated['message'],
            ],
        ];

        try {
            $result = $llmChatService->chat($messages, $validated['context'] ?? null);

            return response()->json([
                'reply' => $result['reply'],
                'model' => $result['model'],
                'provider' => $result['provider'],
            ]);
        } catch (Throwable $exception) {
            Log::error('Assistant chat failed', [
                'message' => $exception->getMessage(),
                'user_id' => $request->user()?->id,
                'team_id' => $request->user()?->team_id,
            ]);

            return response()->json([
                'message' => 'Assistant service is currently unavailable.',
            ], 502);
        }
    }
}
