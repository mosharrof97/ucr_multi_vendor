<!DOCTYPE html>
<html lang="en">

<head>
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title>{{ getAdmin()->name }}</title>

    <meta content="width=device-width, initial-scale=1.0, shrink-to-fit=no" name="viewport" />

    {{-- -- Favicon -- --}}
    <link href="{{ asset(getAdmin()->favicon) }}" rel="icon" type="image/x-icon">

    <!-- Fonts and icons -->
    <script src="{{ asset('assets/backend/js/plugin/webfont/webfont.min.js') }}"></script>
    <script>
        WebFont.load({
            google: {
                families: ["Public Sans:300,400,500,600,700"]
            },
            custom: {
                families: [
                    "Font Awesome 5 Solid", "Font Awesome 5 Regular", "Font Awesome 5 Brands",
                    "simple-line-icons",
                ],
                urls: ["{{ asset('assets/backend/css/fonts.min.css') }}"],
            },
            active: function() {
                sessionStorage.fonts = true;
            },
        });
    </script>
    {{-- -- CSS Files -- --}}
    <link rel="stylesheet" href="{{ asset('assets/backend/css/bootstrap.min.css') }}" />
    <link rel="stylesheet" href="{{ asset('assets/backend/css/kaiadmin.min.css') }}" />
    <script src="{{ asset('assets/backend/js/core/jquery-3.7.1.min.js') }}"></script>
    <script src="{{ asset('assets/backend/js/ckeditor.js') }}"></script>
    <script src="{{ asset('assets/backend/js/sweetalert.js') }}"></script>
    <script src="{{ asset('assets/backend/js/print.js') }}"></script>

    <style>
        .card-header {
            background-color: #b5dfe3 !important;
            padding: .5rem 1.25rem !important;
        }
    </style>
</head>

<body>
    <div class="wrapper">
        {{-- -- Sidebar -- --}}
        <div class="sidebar" data-background-color="dark">
            <div class="sidebar-logo">
                {{-- -- Logo Header -- --}}
                <div class="logo-header" data-background-color="dark">

                    <a href="{{ route('admin.dashboard') }}" class="logo">
                        <img src="{{ getAdminLogo() }}" alt="navbar brand" class="navbar-brand" height="40" />
                    </a>
                    <div class="nav-toggle">
                        <button class="btn btn-toggle toggle-sidebar">
                            <i class="gg-menu-right"></i>
                        </button>
                        <button class="btn btn-toggle sidenav-toggler">
                            <i class="gg-menu-left"></i>
                        </button>
                    </div>
                    <button class="topbar-toggler more">
                        <i class="gg-more-vertical-alt"></i>
                    </button>
                </div>
                {{-- -- End Logo Header -- --}}
            </div>
            <div class="sidebar-wrapper scrollbar scrollbar-inner">
                <div class="sidebar-content">
                    <ul class="nav nav-secondary">
                        <li class="nav-item {{ isActive('admin.dashboard') }}">
                            <a href="{{ route('admin.dashboard') }}" class="">
                                <i class="fas fa-home"></i>
                                <p>Dashboard</p>
                                <span class="caret"></span>
                            </a>
                        </li>



                        {{-- ================= Contact ==================== --}}
                        <li class="nav-item {{ isActive(['admin.contact', 'admin.show.contact']) }}">
                            <a href="{{ route('admin.contact') }}" class="">
                                <i class="fas fa-comments"></i>
                                <span class="sub-item">Contact</span>
                                <span class="badge text-bg-danger">{{ adminUnSeenContactCount() }}</span>
                            </a>
                        </li>
                        {{-- ================= Contact ==================== --}}

                        <li class="nav-item {{ isActive('admin.about') }}">
                            <a href="{{ route('admin.about') }}" class="">
                                <i class="fas fa-eject"></i>
                                <p>About</p>
                                <span class="caret"></span>
                            </a>
                        </li>

                        <li class="nav-item {{ isActive('admin.social_media') }}">
                            <a href="{{ route('admin.social_media') }}" class="">
                                <i class="fas fa-hashtag"></i>
                                <p>Social media</p>
                                <span class="caret"></span>
                            </a>
                        </li>

                        <li class="nav-item {{ isActive('admin.terms_condition') }}">
                            <a href="{{ route('admin.terms_condition') }}" class="">
                                <i class="fas fa-shield-alt"></i>
                                <p>Terms & condition</p>
                                <span class="caret"></span>
                            </a>
                        </li>

                        <li class="nav-item {{ isActive('admin.company') }}">
                            <a href="{{ route('admin.company') }}" class="">
                                <i class="fas fa-shield-alt"></i>
                                <p>Company</p>
                                <span class="caret"></span>
                            </a>
                        </li>

                        <li class="nav-item">
                            <a data-bs-toggle="collapse" href="#role-user">
                                <i class="fas fa-user"></i>
                                <p> User</p>
                                <span class="caret"></span>
                            </a>
                            <div class="collapse" id="role-user">
                                <ul class="nav nav-collapse">
                                    <li>
                                        <a href="{{ route('admin.user.list') }}">
                                            <span class="sub-item">User</span>
                                        </a>
                                    </li>
                                    <li>
                                        <a href="{{ route('admin.user.create') }}">
                                            <span class="sub-item">User Create</span>
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        </li>

                        <li class="nav-item active">
                            <p class="mb-1 mt-2"
                                style="align-items: center; color: #c1bcbc; padding: 6px 25px;  width: 100%;
                                font-size: 1.2rem; font-weight: 600;">
                                Page setup</p>
                        </li>

                        <li class="nav-item {{ isActive('admin.company_info') }}">
                            <a href="{{ route('admin.company_info') }}" class="">
                                <i class="fas fa-info-circle"></i>
                                <p>Company Setup</p>
                                <span class="caret"></span>
                            </a>
                        </li>

                        <li class="nav-item {{ isActive('admin.banner') }}">
                            <a href="{{ route('admin.banner') }}" class="">
                                <i class="fas fa-sliders-h"></i>
                                <p>Banner</p>
                                <span class="caret"></span>
                            </a>
                        </li>

                        {{-- <li class="nav-item {{ isActive('admin.page_title_desc') }}">
                            <a href="{{ route('admin.page_title_desc') }}" class="">
                                <i class="fas fa-wrench"></i>
                                <p>Card & Page Title Desc</p>
                                <span class="caret"></span>
                            </a>
                        </li> --}}


                    </ul>
                </div>
            </div>
        </div>
        {{-- -- End Sidebar -- --}}

        <div class="main-panel">
            <div class="main-header">
                <div class="main-header-logo">
                    {{-- -- Logo Header -- --}}
                    <div class="logo-header" data-background-color="dark"> Hello
                        <a href="{{ route('admin.dashboard') }}" class="logo">
                            <img src="{{ getAdminLogo() }}" alt="navbar brand" class="navbar-brand" height="40" />
                        </a>
                        <div class="nav-toggle">
                            <button class="btn btn-toggle toggle-sidebar">
                                <i class="gg-menu-right"></i>
                            </button>
                            <button class="btn btn-toggle sidenav-toggler">
                                <i class="gg-menu-left"></i>
                            </button>
                        </div>
                        <button class="topbar-toggler more">
                            <i class="gg-more-vertical-alt"></i>
                        </button>
                    </div>
                    {{-- -- End Logo Header -- --}}
                </div>
                {{-- -- Navbar Header -- --}}
                <nav class="navbar navbar-header navbar-header-transparent navbar-expand-lg border-bottom">
                    <div class="container-fluid">
                        <nav
                            class="navbar navbar-header-left navbar-expand-lg navbar-form nav-search p-0 d-none d-lg-flex">
                            <h4>{{ getLogInAdminUser()->admin->name }}</h4>
                        </nav>

                        <ul class="navbar-nav topbar-nav ms-md-auto align-items-center">

                            <li class="nav-item topbar-user dropdown hidden-caret">
                                <a class="dropdown-toggle profile-pic" data-bs-toggle="dropdown" href="#"
                                    aria-expanded="false">
                                    <div class="avatar-sm">
                                        <img src="{{ getLogInAdminUser()->image !== null ? asset(getLogInAdminUser()->image) : asset('assets/img/avatar.jpg') }}"
                                            alt="..." class="avatar-img rounded-circle" />
                                    </div>
                                    <span class="profile-username">
                                        <span class="op-7">Hi,</span>
                                        <span class="fw-bold">{{ getLogInAdminUser()->name }}</span>
                                    </span>
                                </a>
                                <ul class="dropdown-menu dropdown-user animated fadeIn">
                                    <div class="dropdown-user-scroll scrollbar-outer">
                                        <li>
                                            <div class="user-box">
                                                <div class="avatar-lg">
                                                    <img src="{{ getLogInAdminUser()->image !== null ? asset(getLogInAdminUser()->image) : asset('assets/img/avatar.png') }}"
                                                        alt="image profile" class="avatar-img rounded" />
                                                </div>
                                                <div class="u-text">
                                                    <h4>{{ getLogInAdminUser()->name }}</h4>
                                                    <p class="text-muted">{{ getLogInAdminUser()->email }}</p>

                                                </div>
                                            </div>
                                        </li>
                                        <li>
                                            <div class="dropdown-item d-flex justify-content-between mt-3">
                                                <a href="" class="btn btn-xs btn-secondary btn-sm">View
                                                    Profile</a>

                                                <form method="POST" class="" action="{{ route('logout') }}">
                                                    @csrf
                                                    {{-- <a class="dropdown-item ms-2" href="{{ route('admin.logout') }}"
                                                    onclick="event.preventDefault(); this.closest('form').submit();">Log
                                                    out
                                                    </a> --}}
                                                    <input type="submit" class="btn btn-xs btn-secondary btn-sm"
                                                        value="Log Out">
                                                </form>
                                            </div>
                                        </li>
                                    </div>
                                </ul>
                            </li>
                        </ul>
                    </div>
                </nav>
                {{-- -- End Navbar -- --}}
            </div>

            <div class="container">
                <div class="page-inner ">
                    @yield('content')
                </div>
            </div>

            <footer class="footer">
                <div class="container-fluid d-flex justify-content-between">
                    <div class="copyright">
                        &copy; <a class="border-bottom" href="">{{ getadmin()->name }}</a>, All Right
                        Reserved.
                    </div>
                    <div class="">
                        Designed & Distributed By <a class="border-bottom" href="#" target="_blank">It Mind</a>
                    </div>
                </div>
            </footer>
        </div>
    </div>
    {{-- --   Core JS Files   -- --}}
    {{-- <script src="{{ asset('assets/backend/js/core/jquery-3.7.1.min.js') }}"></script> --}}
    <script src="{{ asset('assets/backend/js/core/popper.min.js') }}"></script>
    <script src="{{ asset('assets/backend/js/core/bootstrap.min.js') }}"></script>

    {{-- -- jQuery Scrollbar -- --}}
    <script src="{{ asset('assets/backend/js/plugin/jquery-scrollbar/jquery.scrollbar.min.js') }}"></script>

    <!-- Chart JS -->
    {{-- <script src="assets/backend/js/plugin/chart.js/chart.min.js"></script> --}}

    <!-- jQuery Sparkline -->
    {{-- <script src="{{ asset('assets/backend/js/plugin/jquery.sparkline/jquery.sparkline.min.js')}}"></script> --}}

    <!-- Chart Circle -->
    {{-- <script src="assets/backend/js/plugin/chart-circle/circles.min.js"></script> --}}

    <!-- Datatables -->
    {{-- <script src="assets/backend/js/plugin/datatables/datatables.min.js"></script> --}}

    <!-- Bootstrap Notify -->
    <script src="{{ asset('assets/backend/js/plugin/bootstrap-notify/bootstrap-notify.min.js') }}"></script>

    <!-- jQuery Vector Maps -->
    {{-- <script src="{{ asset('assets/backend/js/plugin/jsvectormap/jsvectormap.min.js')}}"></script>
    <script src="{{ asset('assets/backend/js/plugin/jsvectormap/world.js')}}"></script> --}}

    <!-- Sweet Alert -->
    <script src="{{ asset('assets/backend/js/plugin/sweetalert/sweetalert.min.js') }}"></script>

    <!-- Kaiadmin JS -->
    <script src="{{ asset('assets/backend/js/kaiadmin.min.js') }}"></script>

</body>

</html>
