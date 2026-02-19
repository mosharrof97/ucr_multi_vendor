<?php

use App\Http\Controllers\Company\BIBController;
use App\Http\Controllers\Company\CouponController;
use App\Http\Controllers\Frontend\CartController;
use App\Http\Controllers\Frontend\CheckoutController;
use App\Http\Controllers\Frontend\ContactController;
// use App\Http\Controllers\ContactController;
use App\Http\Controllers\Frontend\HomeController;
use App\Http\Controllers\Frontend\SslCommerzController;
use App\Http\Controllers\ProfileController;
use App\Http\Controllers\ThanaController;
use Illuminate\Support\Facades\Route;

Route::get('/thana', [ThanaController::class, 'thana'])->name('thana');

Route::prefix('/')->group(function () {
    Route::get('', [HomeController::class, 'index'])->name('home');
    Route::get('/about', [HomeController::class, 'about'])->name('about');
    Route::get('/events', [HomeController::class, 'events'])->name('events');
    Route::get('/blog', [HomeController::class, 'blog'])->name('blog');
    Route::get('/contact', [ContactController::class, 'index'])->name('contact');
    Route::post('/contact', [ContactController::class, 'store'])->name('contact.store');

    Route::get('/applied-list', [HomeController::class, 'appliedList'])->name('applied.event.list');
    Route::get('/applied-show/{slug}', [HomeController::class, 'appliedShow'])->name('applied.show');

    Route::get('/applied-bib', [BIBController::class, 'index'])->name('applied.bib');
    Route::get('/applied-bib/{slug}', [BIBController::class, 'invoice'])->name('applied.bib.invoice');

    Route::get('/cart/{slug}', [CartController::class, 'index'])->name('cart');
    Route::post('/add-to-cart', [CartController::class, 'add'])->name('cart.add');
    Route::get('/api', [CouponController::class, 'api'])->name('company.coupon.api');

    Route::get('/checkout/{slug}', [CheckoutController::class, 'checkout'])->name('checkout');
    Route::post('/checkout/{slug}', [CheckoutController::class, 'store'])->name('checkout.store');

    // Route::post('/pay/{slug}', [SslCommerzController::class, 'pay'])->name('ssl.pay');
    // // Route::post('/pay', [SslCommerzController::class, 'pay'])->name('ssl.pay');
    // // Route::post('/pay', [SslCommerzController::class, 'pay'])->name('ssl.pay');

    // Route::post('/success/{slug}', [SslCommerzController::class, 'success'])->name('ssl.success');
    // Route::post('/fail/{slug}', [SslCommerzController::class, 'fail'])->name('ssl.fail');
    // Route::post('/cancel/{slug}', [SslCommerzController::class, 'cancel'])->name('ssl.cancel');
    // Route::post('/ipn', [SslCommerzController::class, 'ipn'])->name('ssl.ipn');

    // 1️⃣ Initiate Payment
    Route::post('/payment/initiate/{slug}', [SslCommerzController::class, 'initiate'] )->name('ssl.pay');
    // 2️⃣ Success Callback (SSL redirect)
    Route::post('/payment/success', [SslCommerzController::class, 'success'] )->name('ssl.success');
    // 3️⃣ Fail Callback
    Route::post('/payment/fail', [SslCommerzController::class, 'fail'] )->name('ssl.fail');
    // 4️⃣ Cancel Callback
    Route::post('/payment/cancel', [SslCommerzController::class, 'cancel'] )->name('ssl.cancel');
    // 5️⃣ IPN (Server to Server Notification)
    Route::post('/payment/ipn', [SslCommerzController::class, 'ipn'] )->name('ssl.ipn');

    Route::get('/payment/{slug}', [CheckoutController::class, 'payment'])->name('payment');
    Route::post('/payment/{slug}', [CheckoutController::class, 'paymentStore'])->name('payment.store');
    Route::get('/invoice/{slug}', [CheckoutController::class, 'invoice'])->name('invoice');
    Route::get('/invoice-download/{slug}', [CheckoutController::class, 'invoiceDownload'])->name('invoiceDownload');
});

// Route::middleware('auth')->group(function () {
//     Route::get('/profile', [ProfileController::class, 'edit'])->name('profile.edit');
//     Route::patch('/profile', [ProfileController::class, 'update'])->name('profile.update');
//     Route::delete('/profile', [ProfileController::class, 'destroy'])->name('profile.destroy');
// });

require __DIR__.'/auth.php';
require __DIR__.'/admin.php';
require __DIR__.'/company_auth.php';
require __DIR__.'/company.php';
