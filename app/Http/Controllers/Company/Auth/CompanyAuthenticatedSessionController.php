<?php

namespace App\Http\Controllers\Company\Auth;

use App\Http\Controllers\Controller;
use App\Http\Requests\Company\LoginRequest;
use Illuminate\Http\RedirectResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\View\View;

class CompanyAuthenticatedSessionController extends Controller
{
    /**
     * Display the login view.
     */
    public function create(): View
    {
        if (Auth::guard('company')->check()) {
            return redirect()->route('company.dashboard');
        }

        return view('company.auth.login');
    }

    /**
     * Handle an incoming authentication request.
     */
    public function store(LoginRequest $request): RedirectResponse
    {
        
        $request->authenticate();

        $request->session()->regenerate();
        
        return redirect()->intended(route('company.dashboard', absolute: false));
    }

    /**
     * Destroy an authenticated session.
     */
    // public function destroy(Request $request): RedirectResponse
    // {
    //     Auth::guard('company')->logout();

    //     $request->session()->invalidate();

    //     $request->session()->regenerateToken();

    //     // return redirect('/');
    //     return redirect()->route('company.login');
    // }

    public function destroy(Request $request): RedirectResponse
    {
        Auth::guard('company')->logout();

        // only invalidate the current session
        // $request->session()->invalidate();
        $request->session()->forget('company');

        $request->session()->regenerateToken();

        return redirect()->route('company.login');
    }
}
