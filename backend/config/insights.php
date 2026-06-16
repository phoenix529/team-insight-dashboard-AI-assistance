<?php

return [

    /*
    |--------------------------------------------------------------------------
    | Insight severity thresholds
    |--------------------------------------------------------------------------
    |
    | Business rules for the rule-based InsightService, tunable without
    | touching code.
    |
    */

    'overdue' => [
        'high' => 10,   // >= this many overdue items => high severity
        'medium' => 3,
    ],

    'skill_gap' => [
        'weak_below' => 60,   // team average below this flags a skill gap
        'high_below' => 50,   // lowest average below this => high severity
    ],

    'inactive_ratio' => [
        'high' => 0.4,    // fraction of the team inactive => high severity
        'medium' => 0.2,
    ],

    'completion_trend' => [
        'min_drop' => 1,   // ignore completion drops smaller than this (points)
        'high' => 10,
        'medium' => 5,
    ],

    'avg_time' => [
        'trim_percentile' => 0.99,   // keep this fraction of completions, dropping the slowest outliers
    ],

    'detail_rows' => 20,    // max rows in an insight "dig deeper" detail table

    'trending_limit' => 8,  // max courses returned by the trending widget

];
