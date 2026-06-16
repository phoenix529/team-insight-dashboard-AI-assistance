<?php

namespace Tests\Unit;

use App\Support\Period;
use Carbon\CarbonImmutable;
use PHPUnit\Framework\TestCase;

class PeriodTest extends TestCase
{
    protected function setUp(): void
    {
        parent::setUp();
        CarbonImmutable::setTestNow(CarbonImmutable::parse('2026-06-15 12:00:00'));
    }

    protected function tearDown(): void
    {
        CarbonImmutable::setTestNow();
        parent::tearDown();
    }

    public function test_this_month_compares_against_the_full_previous_month(): void
    {
        $period = Period::resolve('this_month');

        $this->assertSame('2026-06-01', $period->currentStart->toDateString());
        $this->assertSame('2026-06-15', $period->currentEnd->toDateString());
        $this->assertSame('2026-05-01', $period->previousStart->toDateString());
        // Windows are contiguous and half-open: previous ends where current starts.
        $this->assertTrue($period->previousEnd->equalTo($period->currentStart));
    }

    public function test_this_quarter_starts_at_the_quarter_boundary(): void
    {
        $period = Period::resolve('this_quarter');

        $this->assertSame('2026-04-01', $period->currentStart->toDateString());
        $this->assertSame('2026-01-01', $period->previousStart->toDateString());
        $this->assertTrue($period->previousEnd->equalTo($period->currentStart));
    }

    public function test_year_to_date_uses_an_equal_length_preceding_window(): void
    {
        $period = Period::resolve('ytd');

        $this->assertSame('2026-01-01', $period->currentStart->toDateString());
        $this->assertTrue($period->previousEnd->equalTo($period->currentStart));

        $currentSpan = $period->currentStart->diffInSeconds($period->currentEnd);
        $previousSpan = $period->previousStart->diffInSeconds($period->previousEnd);
        $this->assertEqualsWithDelta($currentSpan, $previousSpan, 1);
    }

    public function test_custom_range_is_inclusive_of_the_end_date(): void
    {
        $period = Period::resolve('custom', '2026-05-01', '2026-05-14');

        $this->assertSame('2026-05-01', $period->currentStart->toDateString());
        $this->assertSame('2026-05-14', $period->currentEnd->toDateString());
        // 14-day inclusive range → previous window immediately precedes it.
        $this->assertTrue($period->previousEnd->equalTo($period->currentStart));
        $this->assertSame('2026-04-17', $period->previousStart->toDateString());
    }
}
