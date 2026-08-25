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
use App\Models\TicketCategory;
use App\Http\Controllers\Api\TicketCategoryController;
use App\Http\Controllers\Api\DepartmentController;
use App\Http\Controllers\Api\SlaController;
use App\Http\Controllers\Api\TicketFieldController;
use Illuminate\Support\Facades\DB;
use App\Http\Controllers\Api\SybaseUserController;


Route::get('/health', function () {
    return response()->json([
        'status' => 'OK',
        'application' => 'Freshwork'
    ]);
});



// Route lama (PostgreSQL)
Route::apiResource('users', UserController::class);

// Route baru (Sybase)
Route::apiResource('sybase-users', SybaseUserController::class);



Route::middleware('auth:sanctum')->group(function () {
    Route::get('/departments', [DepartmentController::class, 'index']);
    Route::post('/departments', [DepartmentController::class, 'store']);
    Route::get('/departments/{id}', [DepartmentController::class, 'show']);
    Route::put('/departments/{id}', [DepartmentController::class, 'update']);
    Route::delete('/departments/{id}', [DepartmentController::class, 'destroy']);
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
// === TAMBAHKAN BARIS INI ===
Route::get('/ticket-categories/{categoryId}/fields', [TicketCategoryController::class, 'getFields']);

Route::post('/ticket-categories', [TicketCategoryController::class, 'store']);
Route::put('/ticket-categories/{id}', [TicketCategoryController::class, 'update']);
Route::delete('/ticket-categories/{id}', [TicketCategoryController::class, 'destroy']);

// === ROUTE TICKET FIELDS YANG KURANG ===
Route::middleware('auth:sanctum')->group(function () {
    Route::get('/ticket-fields', [TicketFieldController::class, 'index']);
    Route::post('/ticket-fields', [TicketFieldController::class, 'store']);
    Route::delete('/ticket-fields/{id}', [TicketFieldController::class, 'destroy']);
});
Route::middleware('auth:sanctum')->group(function () {

    Route::get(
        '/tickets/{ticketId}/comments',
        [TicketCommentController::class, 'index']
    );

    Route::post(
        '/tickets/{ticketId}/comments',
        [TicketCommentController::class, 'store']
    );



});


Route::put(
    '/tickets/{id}/assign',
    [TicketController::class, 'assign']
);

Route::middleware('auth:sanctum')->group(function () {

    Route::get('/tickets', [TicketController::class, 'index']);
    Route::post('/tickets', [TicketController::class, 'store']);
    Route::get('/tickets/{id}', [TicketController::class, 'show']);
    Route::put('/tickets/{id}', [TicketController::class, 'update']);
        Route::post(
    '/tickets/{ticketId}/survey',
    [TicketSurveyController::class, 'store']
);

Route::get(
    '/tickets/{ticketId}/survey',
    [TicketSurveyController::class, 'show']
);
Route::get(
    '/tickets/{ticketId}/worklogs',
    [TicketWorklogController::class, 'index']
);

Route::post(
    '/tickets/{ticketId}/worklogs',
    [TicketWorklogController::class, 'store']
);

Route::get(
    '/tickets/{ticketId}/attachments',
    [TicketAttachmentController::class, 'index']
);

Route::post(
    '/tickets/{ticketId}/attachments',
    [TicketAttachmentController::class, 'store']
);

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

Route::middleware('auth:sanctum')->group(function () {

    Route::get('/users', [UserController::class, 'index']);
    Route::post('/users', [UserController::class, 'store']);
    Route::put('/users/{id}', [UserController::class, 'update']);
    Route::delete('/users/{id}', [UserController::class, 'destroy']);

});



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