<?php

use App\Http\Controllers\Company\Auth\CompanyAuthenticatedSessionController;
use App\Http\Controllers\Company\Auth\ConfirmablePasswordController;
use App\Http\Controllers\Company\Auth\EmailVerificationNotificationController;
use App\Http\Controllers\Company\Auth\EmailVerificationPromptController;
use App\Http\Controllers\Company\Auth\NewPasswordController;
use App\Http\Controllers\Company\Auth\PasswordController;
use App\Http\Controllers\Company\Auth\PasswordResetLinkController;
use App\Http\Controllers\Company\Auth\RegisteredUserController;
use App\Http\Controllers\Company\Auth\VerifyEmailController;
use Illuminate\Support\Facades\Route;

Route::middleware('guest_company')->prefix('company')->group(function () {
    Route::get('register', [RegisteredUserController::class, 'create'])
        ->name('company.register');

    Route::post('register', [RegisteredUserController::class, 'store']);

    Route::get('login', [CompanyAuthenticatedSessionController::class, 'create'])
        ->name('company.login');

    Route::post('login', [CompanyAuthenticatedSessionController::class, 'store']);

    Route::get('forgot-password', [PasswordResetLinkController::class, 'create'])
        ->name('company.password.request');

    Route::post('forgot-password', [PasswordResetLinkController::class, 'store'])
        ->name('company.password.email');

    Route::get('reset-password/{token}', [NewPasswordController::class, 'create'])
        ->name('company.password.reset');

    Route::post('reset-password', [NewPasswordController::class, 'store'])
        ->name('company.password.store');
});

Route::middleware('company')->prefix('company')->group(function () {
    Route::get('verify-email', EmailVerificationPromptController::class)
        ->name('company.verification.notice');

    Route::get('verify-email/{id}/{hash}', VerifyEmailController::class)
        ->middleware(['signed', 'throttle:6,1'])
        ->name('company.verification.verify');

    Route::post('email/verification-notification', [EmailVerificationNotificationController::class, 'store'])
        ->middleware('throttle:6,1')
        ->name('company.verification.send');

    Route::get('confirm-password', [ConfirmablePasswordController::class, 'show'])
        ->name('company.password.confirm');

    Route::post('confirm-password', [ConfirmablePasswordController::class, 'store']);

    Route::put('password', [PasswordController::class, 'update'])->name('company.password.update');

    Route::post('logout', [CompanyAuthenticatedSessionController::class, 'destroy'])
        ->name('company.logout');
});
