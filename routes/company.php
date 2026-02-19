<?php


use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Company\BIBController;
use App\Http\Controllers\Company\BlogController;
// use App\Http\Controllers\Company\ContactController;
use App\Http\Controllers\Company\RoleController;
use App\Http\Controllers\Company\UserController;
use App\Http\Controllers\Company\EventController;
use App\Http\Controllers\Company\OrderController;
use App\Http\Controllers\Company\CouponController;
use App\Http\Controllers\Company\TicketController;
use App\Http\Controllers\Company\CompanyController;
use App\Http\Controllers\Company\CategoryController;
use App\Http\Controllers\Company\DistanceController;

Route::middleware(['company'])->prefix('company')->group(function () {
    Route::get('/', [CompanyController::class, 'list'])->name('company.dashboard');

    // ======= Company Info & bannar ======//
    Route::get('/company-info', [CompanyController::class, 'create'])->name('company_info');
    Route::match(['post', 'put'], '/company-info', [CompanyController::class, 'store'])->name('company_info.store');


    Route::prefix('category')->group(function () {
        Route::get('/', [CategoryController::class, 'index'])->name('company.category');
        Route::post('/', [CategoryController::class, 'store'])->name('company.category.store');
        Route::get('/edit/{slug}', [CategoryController::class, 'edit'])->name('company.category.edit');
        Route::put('/edit/{slug}', [CategoryController::class, 'update']);
        Route::get('/delete/{slug}', [CategoryController::class, 'delete'])->name('company.category.delete');
    });

    Route::prefix('distance')->group(function () {
        Route::get('/', [DistanceController::class, 'index'])->name('company.distance');
        Route::post('/', [DistanceController::class, 'store'])->name('company.distance.store');
        Route::get('/edit/{slug}', [DistanceController::class, 'edit'])->name('company.distance.edit');
        Route::put('/edit/{slug}', [DistanceController::class, 'update']);
        Route::get('/delete/{slug}', [DistanceController::class, 'delete'])->name('company.distance.delete');
    });

    Route::prefix('event')->group(function () {
        Route::get('/', [EventController::class, 'list'])->name('company.event');
        Route::get('/create', [EventController::class, 'index'])->name('company.event.create');
        Route::post('/create', [EventController::class, 'store'])->name('company.event.store');
        Route::get('/edit/{slug}', [EventController::class, 'edit'])->name('company.event.edit');
        Route::put('/edit/{slug}', [EventController::class, 'update']);
        Route::get('/delete/{slug}', [EventController::class, 'delete'])->name('company.event.delete');
    });

    Route::prefix('ticket')->group(function () {
        Route::get('/{slug}', [TicketController::class, 'index'])->name('company.ticket');
        Route::post('/create', [TicketController::class, 'store'])->name('company.ticket.create');
        Route::get('/edit/{slug}', [TicketController::class, 'edit'])->name('company.ticket.edit');
        Route::put('/edit/{slug}', [TicketController::class, 'update']);
        Route::get('/delete/{slug}', [TicketController::class, 'destroy'])->name('company.ticket.delete');
    });

    Route::prefix('coupon')->group(function () {
        Route::get('/', [CouponController::class, 'index'])->name('company.coupon');
        Route::post('/', [CouponController::class, 'store'])->name('company.coupon.store');
        Route::get('/edit/{slug}', [CouponController::class, 'edit'])->name('company.coupon.edit');
        Route::put('/edit/{slug}', [CouponController::class, 'update']);
        Route::get('/delete/{slug}', [CouponController::class, 'delete'])->name('company.coupon.delete');
    });

    Route::prefix('order')->group(function () {
        Route::get('/', [OrderController::class, 'index'])->name('company.order');
        Route::get('/seen', [OrderController::class, 'seen'])->name('company.order.seen');
        Route::get('/show/{slug}', [OrderController::class, 'show'])->name('company.order.show');
        Route::put('/complete/{slug}', [OrderController::class, 'complete'])->name('company.order.complete');
        Route::get('/edit/{slug}', [OrderController::class, 'edit'])->name('company.order.edit');
        Route::put('/edit/{slug}', [OrderController::class, 'update']);
        Route::get('/delete/{slug}', [OrderController::class, 'delete'])->name('company.order.delete');
        Route::delete('/bulk-delete', [OrderController::class, 'destroy'])->name('company.order.bulkDelete');

        Route::post('/import', [OrderController::class, 'import'])->name('company.orders.import');
    });

    Route::prefix('bib')->group(function () {        
        Route::put('/', [BIBController::class, 'store'])->name('company.bib');
    });

    Route::prefix('blog')->group(function () {
        Route::get('/', [BlogController::class, 'index'])->name('company.blog');
        Route::get('/new-blog', [BlogController::class, 'create'])->name('company.create.blog');
        Route::post('/new-blog', [BlogController::class, 'store'])->name('company.store.blog');
        Route::get('/edit/{slug}', [BlogController::class, 'edit'])->name('company.edit.blog');
        Route::put('/edit/{slug}', [BlogController::class, 'update'])->name('company.update.blog');
        Route::delete('/delete/{slug}', [BlogController::class, 'destroy'])->name('company.delete.blog');
    });

    // Route::prefix('contact')->group(function () {
    //     Route::get('/', [ContactController::class, 'list'])->name('company.contact');
    //     Route::put('/seen', [ContactController::class, 'update'])->name('company.update.contact');
    //     Route::get('/show/{id}', [ContactController::class, 'show'])->name('company.show.contact');
    // });

    Route::prefix('role')->group(function () {
        Route::get('/list', [RoleController::class, 'list'])->name('company.user.role.list');
        Route::get('/create', [RoleController::class, 'create'])->name('company.user.role.create');
        Route::post('/create', [RoleController::class, 'store'])->name('company.user.role.store');
    });

    Route::prefix('permission')->group(function () {
        Route::get('/list', [PermissionController::class, 'index'])->name('company.permission.list');
        Route::get('/create', [PermissionController::class, 'create'])->name('company.permission.create');
        Route::post('/create', [PermissionController::class, 'store']);
    });

    Route::prefix('user')->group(function () {
        Route::get('/', [UserController::class, 'list'])->name('company.user.list');
        Route::get('/create', [UserController::class, 'create'])->name('company.user.create');
        Route::post('/create', [UserController::class, 'store'])->name('company.user.store');

        Route::get('/{id}/edit', [UserController::class, 'edit'])->name('company.user.edit');
        Route::put('/{id}/edit', [UserController::class, 'update'])->name('company.user.update');
    });
});
