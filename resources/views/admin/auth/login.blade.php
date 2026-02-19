@extends('admin.auth.layout')
@section('content')
    <div class="container-fluid overflow-hidden py-5 px-lg-0 login " style="background-color: #46000040;">
        {{-- vh-100 --}}
        <div class="container contact-page py-5 px-lg-0">
            <div class="row g-5 mx-lg-0 d-flex justify-content-center">
                <div class="col-md-6 contact-form wow fadeIn text-center" data-wow-delay="0.1s">
                    <a href="#" class="">
                        <img src="{{ getAdminLogo() }}" class="rounded mb-2" alt="" width="" height="80">
                    </a>
                    <h1 class="mb-4">Login Form</h1>
                </div>
            </div>
            <div class="row  mx-lg-0 justify-content-center">
                {{-- Registration Form start --}}
                <div class="col-md-6 contact-form wow fadeIn" data-wow-delay="0.1s" id="signInForm">
                    <div class="card">
                        @include('components.message')
                        <div class="card-header d-flex justify-content-between">
                            <div class="card-title">Log In to Your Account</div>
                        </div>
                        <div class="card-body bg-light p-4">

                            @if (session('status'))
                                <div class="alert alert-success">
                                    <span class="text-success">{{ session('status') }}</span>
                                </div>
                            @endif
                            <form action="{{ route('login') }}" method="post" enctype="multipart/form-data">
                                @csrf
                                <div class="row g-3">
                                    <div class="col-md-12">
                                        <div class="form-floating">
                                            <input type="email" class="form-control" id="email" name="email"
                                                placeholder="Your Email">
                                            <label for="email">Email:<span class="text-danger">*</span></label>

                                            @error('email')
                                                <span class="text-danger">{{ $message }}</span>
                                            @enderror
                                        </div>
                                    </div>

                                    <div class="col-md-12">
                                        <div class="form-floating">
                                            <input type="password" class="form-control" id="password" name="password"
                                                required autocomplete="current-password" />
                                            <label for="password">password:<span class="text-danger">*</span></label>

                                            @error('password')
                                                <span class="text-danger">{{ $message }}</span>
                                            @enderror
                                        </div>
                                    </div>

                                    <div class="col-md-12">
                                        <!-- Remember Me -->
                                        <div class="block mt-4">
                                            <label for="remember_me" class="inline-flex items-center">
                                                <input id="remember_me" type="checkbox"
                                                    class="rounded border-gray-300 text-indigo-600 shadow-sm focus:ring-indigo-500"
                                                    name="remember">
                                                <span class="ms-2 text-sm text-gray-600">{{ __('Remember me') }}</span>
                                            </label>
                                        </div>
                                    </div>

                                    <div class="col-md-12">
                                        <button class="btn btn-primary w-100 py-3" type="submit">Sign in </button>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                {{-- Login Form End --}}
            </div>
        </div>
    </div>

    <script src="{{ asset('assets/js/core/jquery-3.7.1.min.js') }}"></script>
    <script>
        $(document).ready(function() {
            let windowHeight = $(window).height();
            $('.login').css('height', windowHeight + 'px');
        })
    </script>
@endsection
