<?php

namespace App\Support;

use Carbon\CarbonImmutable;

/**
 * A resolved reporting window plus the equal-comparison window that
 * immediately precedes it. All intervals are treated as half-open
 * ranges: [start, end).
 */
final class Period
{
    public function __construct(
        public readonly string $key,
        public readonly string $label,
        public readonly CarbonImmutable $currentStart,
        public readonly CarbonImmutable $currentEnd,
        public readonly CarbonImmutable $previousStart,
        public readonly CarbonImmutable $previousEnd,
    ) {}

    /**
     * Windows resolve in config('app.timezone'): "now" and calendar
     * boundaries follow the app timezone, not the caller's local time.
     *
     * Named periods compare against the full preceding calendar period
     * ("This month" vs all of last month). Year-to-date and custom ranges
     * compare against an equal-length window immediately before.
     */
    public static function resolve(string $key, ?string $start = null, ?string $end = null): self
    {
        $now = CarbonImmutable::now();

        return match ($key) {
            'this_quarter' => self::forQuarter($now),
            'ytd' => self::forYearToDate($now),
            'custom' => self::forCustom($start, $end, $now),
            default => self::forMonth($now),
        };
    }

    private static function forMonth(CarbonImmutable $now): self
    {
        $currentStart = $now->startOfMonth();
        $previousStart = $currentStart->subMonthNoOverflow();

        return new self(
            key: 'this_month',
            label: 'This month',
            currentStart: $currentStart,
            currentEnd: $now,
            previousStart: $previousStart,
            previousEnd: $currentStart,
        );
    }

    private static function forQuarter(CarbonImmutable $now): self
    {
        $currentStart = $now->startOfQuarter();
        $previousStart = $currentStart->subQuarterNoOverflow();

        return new self(
            key: 'this_quarter',
            label: 'This quarter',
            currentStart: $currentStart,
            currentEnd: $now,
            previousStart: $previousStart,
            previousEnd: $currentStart,
        );
    }

    private static function forYearToDate(CarbonImmutable $now): self
    {
        $currentStart = $now->startOfYear();
        $spanSeconds = $currentStart->diffInSeconds($now);

        return new self(
            key: 'ytd',
            label: 'Year to date',
            currentStart: $currentStart,
            currentEnd: $now,
            previousStart: $currentStart->subSeconds((int) $spanSeconds),
            previousEnd: $currentStart,
        );
    }

    private static function forCustom(?string $start, ?string $end, CarbonImmutable $now): self
    {
        $currentStart = $start !== null
            ? CarbonImmutable::parse($start)->startOfDay()
            : $now->startOfMonth();

        // Custom end dates are inclusive: extend to endOfDay, still
        // effectively half-open like the other periods.
        $currentEnd = $end !== null
            ? CarbonImmutable::parse($end)->endOfDay()
            : $now;

        $spanSeconds = (int) $currentStart->diffInSeconds($currentEnd);

        return new self(
            key: 'custom',
            label: 'Custom range',
            currentStart: $currentStart,
            currentEnd: $currentEnd,
            previousStart: $currentStart->subSeconds($spanSeconds),
            previousEnd: $currentStart,
        );
    }
}
