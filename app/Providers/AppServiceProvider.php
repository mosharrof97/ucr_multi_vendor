<?php

namespace App\Providers;

use Illuminate\Pagination\Paginator;
use Illuminate\Support\ServiceProvider;
use Illuminate\Auth\Middleware\Authenticate;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register any application services.
     */
    public function register(): void
    {
        //
    }

    public function boot(): void
    {
        Paginator::useBootstrapFive();
        
        Authenticate::redirectUsing(function ($request) {

            if ($request->expectsJson()) {
                return null;
            }

            if ($request->is('company/*')) {
                return route('company.login');
            }

            if ($request->is('client/*')) {
                return route('client.login');
            }

            return route('login'); // web guard
        });
    }
}
