<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ getAdmin()->name }}</title>
    <link href="{{ asset(getAdmin()->favicon) }}" rel="icon" type="image/x-icon">

    <!-- Bootstrap 5.3.2 CSS -->
    <link href="{{ asset('assets/backend/css/bootstrap.min.css') }}" rel="stylesheet">

    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    {{-- <link rel="stylesheet" href="{{ asset('assets/backend/css/bootstrap-icons.css') }}"> --}}

    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link
        href="https://fonts.googleapis.com/css2?family=Bebas+Neue&family=Oswald:wght@300;400;600;700&family=Rajdhani:wght@300;400;600;700&display=swap"
        rel="stylesheet">

    <!-- Custom CSS -->
    <link rel="stylesheet" href="{{ asset('assets/frontend/css/ucrStyle.css') }}">
    <script src="{{ asset('assets/backend/js/core/jquery-3.7.1.min.js') }}"></script>
</head>

<body>

    <!-- Navigation -->
    <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
        <div class="container">
            <a class="navbar-brand" href="index.html">
                {{-- <span class="brand-icon">⚡</span>
                <span class="brand-text">ULTRA CAMP<span class="brand-accent">RUNNERS</span></span> --}}
                <img style="max-width: 140px;" src="{{ getAdminLogo() }}">
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item ">
                        <a class="nav-link {{ isActive('home') }}" href="{{ route('home') }}">Home</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ isActive('about') }}" href="{{ route('about') }}">About</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ isActive('events') }}" href="{{ route('events') }}">Events</a>
                    </li>
                    {{-- <li class="nav-item">
                        <a class="nav-link" href="team.html">Race Crew</a>
                    </li> --}}
                    {{-- <li class="nav-item">
                        <a class="nav-link" href="shop.html">Shop</a>
                    </li> --}}
                    <li class="nav-item">
                        <a class="nav-link {{ isActive('blog') }}" href="{{ route('blog') }}">Blog</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link {{ isActive('contact') }}" href="{{ route('contact') }}">Contact</a>
                    </li>
                </ul>
                {{-- <li class="">
                    <button onclick="window.location.href='{{ route('applied.event.list') }}'" style="color: #ffffff !important;background-color: #0d0f36;padding: 10px 20px;border-radius: 5px;border: none;">
                        Check status
                    </button>

                </li>
                
                <li class="">
                    <button onclick="window.location.href='{{ route('applied.bib') }}'"
                        style="color: #ffffff !important;background-color: #0d0f36;padding: 10px 20px;border-radius: 5px;border: none;">
                        Check BIB
                    </button>

                </li> --}}
                {{-- <a href="contact.html" class="btn btn-primary-custom ms-lg-3">Register Now</a> --}}
                
                <a href="{{ route('applied.event.list') }}" class="btn btn-primary-custom ms-lg-3">Check status</a>
            
                <a href="{{ route('applied.bib') }}" class="btn btn-primary-custom ms-lg-3">Check BIB</a>
                                    

                                
            </div>
        </div>
    </nav>

    @yield('content')

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="row g-4">
                <!-- About Column -->
                <div class="col-lg-4">
                    <div class="footer-brand">
                        {{-- <span class="brand-icon">⚡</span>
                        <span class="brand-text">ULTRA CAMP<span class="brand-accent">RUNNERS</span></span> --}}
                        <img style="max-width: 140px;" src="{{ getAdminLogo() }}">
                    </div>
                    <p class="footer-description">Building Bangladesh's strongest running community through endurance,
                        dedication, and passion for ultra marathons.</p>
                    <div class="footer-social">
                        <a href="{{ socialMedia('facebook')->url ?? '#' }}" class="social-link"><i class="bi bi-facebook"></i></a>
                        <a href="{{ socialMedia('linkedin')->url ?? '#' }}" class="social-link"><i class="bi bi-linkedin"></i></a>
                        <a href="{{ socialMedia('twitter')->url ?? '#' }}" class="social-link"><i class="bi bi-twitter"></i></a>
                        <a href="{{ socialMedia('youtube')->url ?? '#' }}" class="social-link"><i class="bi bi-youtube"></i></a>
                    </div>
                </div>

                <!-- Quick Links -->
                <div class="col-lg-2 col-md-4">
                    <h5 class="footer-heading">Quick Links</h5>
                    <ul class="footer-links">
                        <li><a href="{{ route('home') }}">Home</a></li>
                        <li><a href="{{ route('about')}}">About Us</a></li>
                        <li><a href="{{ route('events') }}">Events</a></li>
                        {{-- <li><a href="team.html">Race Crew</a></li> --}}
                    </ul>
                </div>

                <!-- Resources -->
                <div class="col-lg-2 col-md-4">
                    <h5 class="footer-heading">Resources</h5>
                    <ul class="footer-links">
                        {{-- <li><a href="shop.html">Shop</a></li> --}}
                        <li><a href="{{ route('blog') }}">Blog</a></li>
                        <li><a href="{{ route('contact') }}">Contact</a></li>
                        {{-- <li><a href="#">FAQ</a></li> --}}
                    </ul>
                </div>

                <!-- Contact Info -->
                <div class="col-lg-4 col-md-4">
                    <h5 class="footer-heading">Contact Us</h5>
                    <ul class="footer-contact">
                        <li>
                            <i class="bi bi-geo-alt"></i>
                            <span>{{ getAdmin()->address }}</span>
                        </li>
                        <li>
                            <i class="bi bi-telephone"></i>
                            <span>{{ getAdmin()->phone }}</span>
                        </li>
                        <li>
                            <i class="bi bi-envelope"></i>
                            <span>{{ getAdmin()->email }}</span>
                        </li>
                    </ul>
                </div>
            </div>

            <div class="footer-bottom">
                <div class="row align-items-center">
                    <div class="col-md-6 text-center text-md-start">
                        <p class="copyright">&copy; 2026 UCR. All rights reserved.</p>
                    </div>
                    <div class="col-md-6 text-center text-md-end">
                        <div class="footer-bottom-links">
                            <a href="#">Privacy Policy</a>
                            <span>•</span>
                            <a href="#">Terms of Service</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </footer>

    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

    <!-- Custom JavaScript for Navbar Scroll Effect -->
    <script>
        // Navbar scroll effect
        window.addEventListener('scroll', function() {
            const navbar = document.querySelector('.navbar');
            if (window.scrollY > 50) {
                navbar.classList.add('scrolled');
            } else {
                navbar.classList.remove('scrolled');
            }
        });
    </script>
</body>

</html>
