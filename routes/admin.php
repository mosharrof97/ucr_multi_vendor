<?php

use App\Http\Controllers\Admin\AdminController;
use App\Http\Controllers\Admin\AboutController;
use App\Http\Controllers\Admin\BannerController;
use App\Http\Controllers\Frontend\ContactController;
use App\Http\Controllers\Admin\CompanyInfoController;
use App\Http\Controllers\Admin\RoleController;
use App\Http\Controllers\Admin\SocialMediaController;
use App\Http\Controllers\Admin\TermsConditionController;
use App\Http\Controllers\Admin\AdminUserController;
use Illuminate\Support\Facades\Route;
use App\Http\Controllers\Admin\RegisteredCompanyController;

Route::middleware(['auth'])->prefix('admin')->group(function () {
    Route::get('/', [AdminController::class, 'list'])->name('admin.dashboard');

    // ======= Company Info & bannar ======//
    Route::get('/company-info', [CompanyInfoController::class, 'create'])->name('admin.company_info');
    Route::match(['post', 'put'], '/company-info', [CompanyInfoController::class, 'store'])->name('admin.company_info.store');

    Route::prefix('banner')->group(function () {
        Route::get('/', [BannerController::class, 'index'])->name('admin.banner');

        Route::match(['post', 'put'], '/banner', [BannerController::class, 'store'])->name('admin.banner.store');
    });

    // Route::prefix('page_title_desc')->group(function () {
    //     Route::get('/', [SettingController::class, 'create'])->name('admin.page_title_desc');
    //     Route::match(['post', 'put'], '/', [SettingController::class, 'store']);
    // });

    Route::prefix('social-media')->group(function () {
        Route::get('/', [SocialMediaController::class, 'index'])->name('admin.social_media');
        Route::match(['post', 'put'], '/', [SocialMediaController::class, 'store']);
    });

    Route::prefix('about')->group(function () {
        Route::get('/', [AboutController::class, 'index'])->name('admin.about');
        Route::match(['post', 'put'], '/', [AboutController::class, 'store'])->name('admin.about.store');
    });

    
    Route::prefix('contact')->group(function () {
        Route::get('/', [ContactController::class, 'list'])->name('admin.contact');
        Route::put('/seen', [ContactController::class, 'update'])->name('admin.update.contact');
        Route::get('/show/{id}', [ContactController::class, 'show'])->name('admin.show.contact');
    });

    Route::prefix('terms-condition')->group(function () {
        Route::get('/', [TermsConditionController::class, 'create'])->name('admin.terms_condition');
        Route::match(['post', 'put'], '/', [TermsConditionController::class, 'store'])->name('admin.store.terms_condition');
    });

    Route::prefix('company')->group(function () {
        Route::get('/', [RegisteredCompanyController::class, 'index'])->name('admin.company');
        Route::get('/create', [RegisteredCompanyController::class, 'create'])->name('admin.company.create');
        Route::post('/create', [RegisteredCompanyController::class, 'store'])->name('admin.company.store');
    });

    Route::prefix('role')->group(function () {
        Route::get('/list', [RoleController::class, 'list'])->name('admin.user.role.list');
        Route::get('/create', [RoleController::class, 'create'])->name('admin.user.role.create');
        Route::post('/create', [RoleController::class, 'store'])->name('admin.user.role.store');
    });

    Route::prefix('permission')->group(function () {
        Route::get('/list', [PermissionController::class, 'index'])->name('admin.permission.list');
        Route::get('/create', [PermissionController::class, 'create'])->name('admin.permission.create');
        Route::post('/create', [PermissionController::class, 'store']);
    });

    Route::prefix('user')->group(function () {
        Route::get('/', [AdminUserController::class, 'list'])->name('admin.user.list');
        Route::get('/create', [AdminUserController::class, 'create'])->name('admin.user.create');
        Route::post('/create', [AdminUserController::class, 'store'])->name('admin.user.store');

        Route::get('/{id}/edit', [AdminUserController::class, 'edit'])->name('admin.user.edit');
        Route::put('/{id}/edit', [AdminUserController::class, 'update'])->name('admin.user.update');
    });
});
