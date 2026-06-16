<?php

namespace App\Models\Concerns;

use Carbon\CarbonInterface;
use Illuminate\Database\Eloquent\Builder;

trait HasTimestampWindow
{
    /**
     * Constrain the query to rows whose $column falls within [start, end).
     *
     * @param  Builder<static>  $query
     * @return Builder<static>
     */
    public function scopeWithinWindow(Builder $query, string $column, CarbonInterface $start, CarbonInterface $end): Builder
    {
        return $query
            ->where($column, '>=', $start)
            ->where($column, '<', $end);
    }
}
