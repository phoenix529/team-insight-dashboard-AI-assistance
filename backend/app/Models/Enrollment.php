<?php

namespace App\Models;

use App\Models\Concerns\HasTimestampWindow;
use Carbon\CarbonInterface;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Enrollment extends Model
{
    use HasFactory, HasTimestampWindow;

    /**
     * @var list<string>
     */
    protected $fillable = [
        'user_id',
        'course_id',
        'completed_lessons',
        'completion_pct',
        'hours_spent',
        'completed_at',
        'due_date',
    ];

    /**
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'completion_pct' => 'decimal:2',
            'hours_spent' => 'decimal:2',
            'completed_at' => 'datetime',
            'due_date' => 'date',
        ];
    }

    /**
     * @return BelongsTo<User, $this>
     */
    public function user(): BelongsTo
    {
        return $this->belongsTo(User::class);
    }

    /**
     * @return BelongsTo<Course, $this>
     */
    public function course(): BelongsTo
    {
        return $this->belongsTo(Course::class);
    }

    /**
     * Enrolments active at any point within the half-open window [start, end):
     * created before the window ended and not completed before it began.
     *
     * @param  Builder<Enrollment>  $query
     * @return Builder<Enrollment>
     */
    public function scopeActiveDuring(Builder $query, CarbonInterface $start, CarbonInterface $end): Builder
    {
        return $query
            ->where('created_at', '<', $end)
            ->where(function (Builder $inner) use ($start): void {
                $inner->whereNull('completed_at')->orWhere('completed_at', '>=', $start);
            });
    }
}
