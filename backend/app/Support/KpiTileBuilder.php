<?php

namespace App\Support;

/**
 * Shapes a current/previous metric pair into the KPI tile payload: value,
 * previous, and a delta with display string, direction, and sentiment.
 * Null means "no data": the delta renders as the neutral em-dash, but the
 * tile value stays numeric (0).
 */
final class KpiTileBuilder
{
    /**
     * @return array<string, mixed>
     */
    public static function build(
        string $key,
        string $label,
        string $format,
        bool $higherIsGood,
        string $deltaUnit,
        float|int|null $current,
        float|int|null $previous,
    ): array {
        $delta = self::buildDelta($current, $previous, $higherIsGood, $deltaUnit);

        return [
            'key' => $key,
            'label' => $label,
            'format' => $format,
            'value' => $current ?? 0,
            'previous' => $previous ?? 0,
            'delta' => $delta,
        ];
    }

    /**
     * @return array<string, mixed>
     */
    private static function buildDelta(
        float|int|null $current,
        float|int|null $previous,
        bool $higherIsGood,
        string $unit,
    ): array {
        // Either window without data, or both zero: nothing to compare.
        if ($current === null || $previous === null
            || ((float) $current === 0.0 && (float) $previous === 0.0)) {
            return [
                'display' => '—',
                'value' => 0,
                'percent' => null,
                'direction' => 'flat',
                'sentiment' => 'neutral',
            ];
        }

        $diff = round((float) $current - (float) $previous, 1);

        // No prior baseline but we have current activity.
        if ((float) $previous === 0.0) {
            return [
                'display' => 'New',
                'value' => $diff,
                'percent' => null,
                'direction' => 'up',
                'sentiment' => $higherIsGood ? 'good' : 'bad',
            ];
        }

        $percent = (int) round((($current - $previous) / abs($previous)) * 100);
        $direction = $diff > 0 ? 'up' : ($diff < 0 ? 'down' : 'flat');

        $sentiment = 'neutral';
        if ($diff !== 0.0) {
            $isPositiveChange = $diff > 0;
            $sentiment = ($isPositiveChange === $higherIsGood) ? 'good' : 'bad';
        }

        return [
            'display' => self::formatDelta($diff, $unit),
            'value' => $diff,
            'percent' => $percent,
            'direction' => $direction,
            'sentiment' => $sentiment,
        ];
    }

    private static function formatDelta(float $diff, string $unit): string
    {
        $sign = $diff > 0 ? '+' : ($diff < 0 ? '−' : '');
        $magnitude = abs($diff);

        return match ($unit) {
            'h' => $sign.rtrim(rtrim(number_format($magnitude, 1), '0'), '.').'h',
            'pct' => $sign.(int) round($magnitude).'%',
            default => $sign.number_format($magnitude),
        };
    }
}
