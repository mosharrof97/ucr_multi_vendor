<!DOCTYPE html>
<html lang="en">

<head>
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <title>{{ getCompany()->name }}</title>

    <meta content="width=device-width, initial-scale=1.0, shrink-to-fit=no" name="viewport" />

    {{-- -- Favicon -- --}}
    <link href="{{ asset(getCompany()->favicon) }}" rel="icon" type="image/x-icon">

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

                    <a href="{{ route('company.dashboard') }}" class="logo">
                        <img src="{{ getCompanyLogo() }}"
                            alt="navbar brand" class="navbar-brand" height="40" />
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
                        <li class="nav-item {{ isActive('company.dashboard') }}">
                            <a href="{{ route('company.dashboard') }}" class="">
                                <i class="fas fa-home"></i>
                                <p>Dashboard</p>
                                <span class="caret"></span>
                            </a>
                        </li>

                        <li
                            class="nav-item {{ isActive(['company.blog', 'company.create.blog', 'company.edit.blog']) }}">
                            <a href="{{ route('company.blog') }}" class="">
                                <i class="fab fa-blogger-b"></i>
                                <p>Blog</p>
                                <span class="caret"></span>
                            </a>
                        </li>

                        <li
                            class="nav-item {{ isActive(['company.event', 'company.event.create', 'company.event.edit', 'company.category', 'company.category.edit', 'company.subcategory', 'company.subcategory.edit']) }}">
                            <a data-bs-toggle="collapse" href="#service">
                                <i class="fab fa-servicestack"></i>
                                <p>Event</p>
                                <span class="caret"></span>
                            </a>
                            <div class="collapse {{ isActive(['company.event', 'company.event.create', 'company.event.edit', 'company.category', 'company.category.edit', 'company.distance', 'company.distance.edit','company.ticket','company.ticket.edit']) ? 'show' : '' }}"
                                id="service">
                                <ul class="nav nav-collapse">
                                    {{-- <li>
                                        <a href="{{ route('company.event.create') }}">
                                            <span class="sub-item">Create Event</span>
                                        </a>
                                    </li> --}}
                                    <li class="nav-item {{ isActive('company.event', 'company.event.create', 'company.event.edit','company.ticket','company.ticket.edit') }}">
                                        <a href="{{ route('company.event') }}">
                                            <span class="sub-item">Event list</span>
                                        </a>
                                    </li>

                                    <li class="nav-item {{ isActive('company.category', 'company.category.edit') }}">
                                        <a href="{{ route('company.category') }}">
                                            <span class="sub-item">Category</span>
                                        </a>
                                    </li>

                                    <li class="nav-item {{ isActive('company.distance', 'company.distance.edit') }}">
                                        <a href="{{ route('company.distance') }}">
                                            <span class="sub-item">Distance</span>
                                        </a>
                                    </li>
                                </ul>
                            </div>
                        </li>

                        <li class="nav-item {{ isActive(['company.coupon', 'company.coupon.edit']) }}">
                            <a href="{{ route('company.coupon') }}" class="">
                                <i class="fas fa-money-bill"></i>
                                <p>Coupon</p>
                                <span class="caret"></span>
                            </a>
                        </li>


                        {{-- ================= Order ==================== --}}
                        <li
                            class="nav-item {{ isActive(['company.order', 'company.order.edit', 'company.order.view']) }}">
                            <a href="{{ route('company.order') }}" class="">
                                <i class="fas fa-shopping-cart"></i>
                                <span class="sub-item">Order</span>
                                <span class="badge text-bg-danger">{{ adminUnSeenOrderCount() }}</span>
                            </a>
                        </li>
                        {{-- ================= Order ==================== --}}

                        {{-- ================= Contact ==================== --}}
                        {{-- <li class="nav-item {{ isActive(['company.contact', 'company.show.contact']) }}">
                            <a href="{{ route('company.contact') }}" class="">
                                <i class="fas fa-comments"></i>
                                <span class="sub-item">Contact</span>
                                <span class="badge text-bg-danger">{{ adminUnSeenContactCount() }}</span>
                            </a>
                        </li> --}}
                        {{-- ================= Contact ==================== --}}

                        <li class="nav-item">
                            <a data-bs-toggle="collapse" href="#role-user">
                                <i class="fas fa-user"></i>
                                <p> User</p>
                                <span class="caret"></span>
                            </a>
                            <div class="collapse" id="role-user">
                                <ul class="nav nav-collapse">
                                    <li>
                                        <a href="{{ route('company.user.list') }}">
                                            <span class="sub-item">User</span>
                                        </a>
                                    </li>
                                    <li>
                                        <a href="{{ route('company.user.create') }}">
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

                        <li class="nav-item {{ isActive('company_info') }}">
                            <a href="{{ route('company_info') }}" class="">
                                <i class="fas fa-info-circle"></i>
                                <p>Company Setup</p>
                                <span class="caret"></span>
                            </a>
                        </li>                        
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
                        <a href="{{ route('company.dashboard') }}" class="logo">
                            <img src="{{ getCompanyLogo() }}"
                                alt="navbar brand" class="navbar-brand" height="40" />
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
                            <h4>{{ getLogInCompanyUser()->company->name }}</h4>
                        </nav>

                        <ul class="navbar-nav topbar-nav ms-md-auto align-items-center">

                            <li class="nav-item topbar-user dropdown hidden-caret">
                                <a class="dropdown-toggle profile-pic" data-bs-toggle="dropdown" href="#"
                                    aria-expanded="false">
                                    <div class="avatar-sm">
                                        <img src="{{ getLogInCompanyUser()->image !== null ? asset(getLogInCompanyUser()->image) : asset('assets/img/avatar.jpg') }}"
                                            alt="..." class="avatar-img rounded-circle" />
                                    </div>
                                    <span class="profile-username">
                                        <span class="op-7">Hi,</span>
                                        <span class="fw-bold">{{ getLogInCompanyUser()->name }}</span>
                                    </span>
                                </a>
                                <ul class="dropdown-menu dropdown-user animated fadeIn">
                                    <div class="dropdown-user-scroll scrollbar-outer">
                                        <li>
                                            <div class="user-box">
                                                <div class="avatar-lg">
                                                    <img src="{{ getLogInCompanyUser()->image !== null ? asset(getLogInCompanyUser()->image) : asset('assets/img/avatar.png') }}"
                                                        alt="image profile" class="avatar-img rounded" />
                                                </div>
                                                <div class="u-text">
                                                    <h4>{{ getLogInCompanyUser()->name }}</h4>
                                                    <p class="text-muted">{{ getLogInCompanyUser()->email }}</p>

                                                </div>
                                            </div>
                                        </li>
                                        <li>
                                            <div class="dropdown-item d-flex justify-content-between mt-3">
                                                <a href="" class="btn btn-xs btn-secondary btn-sm">View
                                                    Profile</a>

                                                <form method="POST" class="" action="{{ route('company.logout') }}">
                                                    @csrf
                                                    {{-- <a class="dropdown-item ms-2" href="{{ route('company.logout') }}"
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
                        &copy; <a class="border-bottom" href="">{{ getCompany()->name }}</a>, All Right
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
