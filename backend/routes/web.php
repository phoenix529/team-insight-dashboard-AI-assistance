<?php

use Illuminate\Support\Facades\Route;

// The SPA lives in /frontend. This route keeps the API host's root from 404ing.
Route::get('/', function () {
    return response()->json([
        'app' => config('app.name'),
        'status' => 'ok',
        'api' => url('/api/v1'),
    ]);
});
