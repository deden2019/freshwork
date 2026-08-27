<?php

use Illuminate\Support\Facades\Route;
use Illuminate\Http\Request;
use App\Http\Controllers\Api\AuthController;
use App\Http\Controllers\Api\RoleController;
use App\Http\Controllers\Api\PermissionController;
use App\Http\Controllers\Api\UserController;
use App\Http\Controllers\Api\DashboardController;
use App\Http\Controllers\Api\TicketController;
use App\Http\Controllers\Api\TicketCommentController;
use App\Http\Controllers\Api\TicketAttachmentController;
use App\Http\Controllers\Api\TicketWorklogController;
use App\Http\Controllers\Api\TicketSurveyController;
use App\Http\Controllers\Api\TicketCategoryController;
use App\Http\Controllers\Api\DepartmentController;
use App\Http\Controllers\Api\SlaController;
use App\Http\Controllers\Api\TicketFieldController;
use App\Http\Controllers\Api\SybaseUserController; // <-- PERBAIKAN 1: Ditambahkan di sini
use Illuminate\Support\Facades\DB;
use App\Http\Controllers\Api\SettingsController;


Route::get('/health', function () {
    return response()->json([
        'status' => 'OK',
        'application' => 'Freshwork'
    ]);
});


// Bisa diakses publik untuk ambil logo di halaman login
Route::get('/settings', [SettingsController::class, 'index']);



// === ROUTE USER POSTGRES & SYBASE ===
Route::apiResource('users', UserController::class);
Route::apiResource('sybase-users', SybaseUserController::class); // <-- PERBAIKAN 2: Rute Sybase aktif di sini
Route::get('/sybase-users', [SybaseUserController::class, 'index']);
Route::post('/sybase-login', [SybaseUserController::class, 'login']);
Route::post('/login', [SybaseUserController::class, 'login']);

// === PINDAHKAN KE LUAR MIDDLEWARE AUTH SANCTUM ===
Route::get('/departments', [DepartmentController::class, 'index']);
Route::get('/departments/{id}', [DepartmentController::class, 'show']);

// Jika create/update/delete department tetap butuh admin, buat terpisah di dalam auth:sanctum (opsional)
Route::middleware('auth:sanctum')->group(function () {
    Route::post('/departments', [DepartmentController::class, 'store']);
    Route::put('/departments/{id}', [DepartmentController::class, 'update']);
    Route::delete('/departments/{id}', [DepartmentController::class, 'destroy']);
    Route::get('/settings', [SettingsController::class, 'index']);
    Route::post('/settings', [SettingsController::class, 'update']);
    // Pindahkan ke dalam sini agar terlindungi token Sanctum
    Route::get('/company-profile', [CompanyProfileController::class, 'show']);
    Route::put('/company-profile', [CompanyProfileController::class, 'update']);
});
Route::get('/support-groups', function () {
    return response()->json([
        'status' => 'success',
        'data'   => DB::table('support_groups')->select('id', 'group_name')->get()
    ]);
});

Route::get('/ticket-categories', [TicketCategoryController::class, 'index']);
Route::get('/ticket-categories/list-all', [TicketCategoryController::class, 'listAll']);
Route::post('/slas', [SlaController::class, 'store']);
Route::get('/ticket-categories/{categoryId}/fields', [TicketCategoryController::class, 'getFields']);

Route::post('/ticket-categories', [TicketCategoryController::class, 'store']);
Route::put('/ticket-categories/{id}', [TicketCategoryController::class, 'update']);
Route::delete('/ticket-categories/{id}', [TicketCategoryController::class, 'destroy']);

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/ticket-fields', [TicketFieldController::class, 'index']);
    Route::post('/ticket-fields', [TicketFieldController::class, 'store']);
    Route::delete('/ticket-fields/{id}', [TicketFieldController::class, 'destroy']);
});

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/tickets/{ticketId}/comments', [TicketCommentController::class, 'index']);
    Route::post('/tickets/{ticketId}/comments', [TicketCommentController::class, 'store']);
});

Route::put('/tickets/{id}/assign', [TicketController::class, 'assign']);

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/tickets', [TicketController::class, 'index']);
    Route::post('/tickets', [TicketController::class, 'store']);
    Route::get('/tickets/{id}', [TicketController::class, 'show']);
    Route::put('/tickets/{id}', [TicketController::class, 'update']);
    
    Route::post('/tickets/{ticketId}/survey', [TicketSurveyController::class, 'store']);
    Route::get('/tickets/{ticketId}/survey', [TicketSurveyController::class, 'show']);
    Route::get('/tickets/{ticketId}/worklogs', [TicketWorklogController::class, 'index']);
    Route::post('/tickets/{ticketId}/worklogs', [TicketWorklogController::class, 'store']);
    Route::get('/tickets/{ticketId}/attachments', [TicketAttachmentController::class, 'index']);
    Route::post('/tickets/{ticketId}/attachments', [TicketAttachmentController::class, 'store']);

    Route::get('/debug-token', function (Request $request) {
        return [
            'bearer' => $request->bearerToken(),
            'user' => $request->user(),
        ];
    });
});

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/dashboard', [DashboardController::class, 'index']);
});

// Catatan: Route users yang dibungkus auth:sanctum di bawah ini sudah dicover oleh apiResource di atas, jadi dibersihkan agar tidak duplikat.

Route::middleware('auth:sanctum')->group(function () {
    // SLA Management Routes
    Route::get('/slas', [SlaController::class, 'index']);
    Route::put('/slas/{id}', [SlaController::class, 'update']);
});

Route::middleware('auth:sanctum')->group(function () {
    Route::get('/roles', [RoleController::class, 'index']);
    Route::get('/permissions', [PermissionController::class, 'index']);
});

Route::prefix('auth')->group(function () {
    Route::post('/login', [AuthController::class, 'login']);

    Route::middleware('auth:sanctum')->group(function () {
        Route::get('/me', [AuthController::class, 'me']);
        Route::post('/logout', [AuthController::class, 'logout']);
    });
});