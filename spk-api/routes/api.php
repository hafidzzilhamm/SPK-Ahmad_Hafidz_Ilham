<?php

use Illuminate\Http\Request;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\SmartphoneController;

/*
|--------------------------------------------------------------------------
| API Routes
|--------------------------------------------------------------------------
|
| Here is where you can register API routes for your application. These
| routes are loaded by the RouteServiceProvider and all of them will
| be assigned to the "api" middleware group. Make something great!
|
*/

Route::middleware('auth:sanctum')->get('/user', function (Request $request) {
    return $request->user();
});

Route::post('/vikor/hitung', [SmartphoneController::class, 'hitungDanSimpanVikor']);
Route::post('/wp/hitung', [SmartphoneController::class, 'hitungDanSimpanWP']);
Route::get('/spk/vikor-proses', [SmartphoneController::class, 'hitungDanSimpanVikor']);
Route::post('/spk/wp-proses', [SmartphoneController::class, 'hitungDanSimpanWP']);

Route::get('/perbandingan', [SmartphoneController::class, 'bandingkanMetode']);
Route::get('/vikor/ranking', [SmartphoneController::class, 'getVikorRanking']);
Route::get('/wp/ranking', [SmartphoneController::class, 'getWpRanking']);

Route::apiResource('smartphones', SmartphoneController::class);

