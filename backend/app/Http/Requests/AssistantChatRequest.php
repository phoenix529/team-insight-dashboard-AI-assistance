<?php

namespace App\Http\Requests;

use Closure;
use Illuminate\Foundation\Http\FormRequest;

class AssistantChatRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /**
     * @return array<string, array<int, mixed>>
     */
    public function rules(): array
    {
        return [
            'message' => ['required', 'string', 'max:4000'],
            'history' => ['nullable', 'array', 'max:20'],
            // The system prompt is set server-side. A client "system" role
            // could override it, so only user/assistant turns are accepted.
            'history.*.role' => ['required_with:history', 'in:user,assistant'],
            'history.*.content' => ['required_with:history', 'string', 'max:4000'],
            'context' => [
                'nullable',
                'array',
                // Cap serialized size so a caller cannot inflate the paid LLM prompt.
                function (string $attribute, mixed $value, Closure $fail): void {
                    if (strlen((string) json_encode($value)) > (int) config('services.llm.context_max_bytes', 16000)) {
                        $fail('The context payload is too large.');
                    }
                },
            ],
        ];
    }
}
