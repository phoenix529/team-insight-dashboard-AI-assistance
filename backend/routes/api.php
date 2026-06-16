<?php

use App\Http\Controllers\Api\AssistantController;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\DashboardController;
use App\Http\Controllers\Api\PreferenceController;
use Illuminate\Support\Facades\Route;

Route::prefix('v1')->group(function (): void {
    // Throttled to blunt brute-force attempts.
    Route::post('/auth/login', [AuthController::class, 'login'])
        ->middleware('throttle:5,1');

    Route::middleware('auth:sanctum')->group(function (): void {
        // Outside the manager check: a demoted user must still be able to revoke their own token.
        Route::get('/auth/me', [AuthController::class, 'me']);
        Route::post('/auth/logout', [AuthController::class, 'logout']);

        Route::middleware('manager')->group(function (): void {
            Route::prefix('dashboard')->group(function (): void {
                Route::get('/kpis', [DashboardController::class, 'kpis']);
                Route::get('/activity', [DashboardController::class, 'activity']);
                Route::get('/skills', [DashboardController::class, 'skills']);
                Route::get('/completion', [DashboardController::class, 'completion']);
                Route::get('/fleet', [DashboardController::class, 'fleet']);
                Route::get('/trending', [DashboardController::class, 'trending']);
                Route::get('/insights', [DashboardController::class, 'insights']);
            });

            Route::get('/preferences', [PreferenceController::class, 'index']);
            Route::put('/preferences/{widget}', [PreferenceController::class, 'update']);

            // Each call hits a paid LLM, so throttle per user to contain cost.
            Route::post('/assistant/chat', [AssistantController::class, 'chat'])
                ->middleware('throttle:20,1');
        });
    });
});
