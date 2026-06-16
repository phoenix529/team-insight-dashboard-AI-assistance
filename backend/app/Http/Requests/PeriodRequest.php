<?php

namespace App\Http\Requests;

use App\Support\Period;
use Illuminate\Foundation\Http\FormRequest;

class PeriodRequest extends FormRequest
{
    public function authorize(): bool
    {
        return true;
    }

    /**
     * @return array<string, array<int, string>>
     */
    public function rules(): array
    {
        return [
            'period' => ['nullable', 'string', 'in:this_month,this_quarter,ytd,custom'],
            'start' => ['nullable', 'date', 'required_if:period,custom'],
            'end' => ['nullable', 'date', 'after_or_equal:start', 'required_if:period,custom'],
        ];
    }

    public function toPeriod(): Period
    {
        /** @var string $key */
        $key = $this->validated('period', 'this_month') ?? 'this_month';

        return Period::resolve(
            $key,
            $this->validated('start'),
            $this->validated('end'),
        );
    }
}
