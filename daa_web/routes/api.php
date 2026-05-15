<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\AlgorithmController;
use App\Http\Controllers\AuthController;

// 1. Dijkstra Algorithm Endpoint
// Access this via: http://127.0.0.1:8000/api/calculate-path
Route::get('/calculate-path', [AlgorithmController::class, 'findPath']);

// 2. Authentication Endpoints
// Access these via POST requests
Route::post('/signup', [AuthController::class, 'signup']);
Route::post('/signin', [AuthController::class, 'signin']);

// 3. Default Protected User Route (Keep this for later)
Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});