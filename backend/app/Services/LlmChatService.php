<?php

namespace App\Services;

use Illuminate\Support\Facades\Http;
use RuntimeException;

class LlmChatService
{
    public function chat(array $messages, ?array $context = null): array
    {
        $apiKey = (string) config('services.llm.api_key');
        $baseUrl = rtrim((string) config('services.llm.base_url'), '/');
        $model = (string) config('services.llm.model');
        $timeout = (int) config('services.llm.timeout', 25);
        $temperature = (float) config('services.llm.temperature', 0.2);

        if ($apiKey === '') {
            throw new RuntimeException('LLM_API_KEY is not configured.');
        }

        $systemMessage = [
            'role' => 'system',
            'content' => 'You are a concise analytics assistant for a team learning dashboard. Use provided context data when relevant and avoid fabricating unavailable details.',
        ];

        if ($context !== null && $context !== []) {
            $systemMessage['content'] .= "\n\nContext JSON:\n".json_encode($context);
        }

        $payloadMessages = array_merge([$systemMessage], $messages);

        $response = Http::baseUrl($baseUrl)
            ->timeout($timeout)
            ->withToken($apiKey)
            ->post('/chat/completions', [
                'model' => $model,
                'messages' => $payloadMessages,
                'temperature' => $temperature,
            ]);

        if ($response->failed()) {
            throw new RuntimeException('LLM provider request failed with status '.$response->status());
        }

        $reply = (string) data_get($response->json(), 'choices.0.message.content', '');

        if ($reply === '') {
            throw new RuntimeException('LLM provider returned an empty response.');
        }

        return [
            'reply' => $reply,
            'model' => $model,
            'provider' => 'openai-compatible',
        ];
    }
}
