@extends('frontend.partial.layout')
@section('content')
    {{-- <!-- Hero Section -->
     <section class="hero-section">
        <div class="hero-overlay"></div>
        <div class="hero-content">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-lg-10 text-center">
                        <div class="hero-badge">EST. 2018</div>
                        <h1 class="hero-title animate-in">ULTRA CAMP<br><span class="title-accent">RUNNERS</span></h1>
                        <div class="hero-divider"></div>
                        <p class="hero-subtitle animate-in-delay-1">Running • Marathon • Community</p>
                        <p class="hero-description animate-in-delay-2">Push your limits. Break boundaries. Join Bangladesh's
                            premier ultra marathon community.</p>
                        <a href="events.html" class="btn btn-hero-primary animate-in-delay-3">Join Our Next Race</a>
                        <a href="about.html" class="btn btn-hero-secondary animate-in-delay-3">Learn More</a>
                    </div>
                </div>
            </div>
        </div>
        <div class="hero-scroll">
            <i class="bi bi-chevron-down"></i>
        </div>
    </section> --}}

    <!-- Hero Section -->
    <x-home-bannar :image="asset(banner())" title="UCR" highlight="RUNNERS" subtitle="Running • Marathon • Community"
        description="Push your limits. Break boundaries. Join Bangladesh's premier ultra marathon community."
        primary-text="Join Our Next Race" :primary-link="route('events')" secondary-text="Learn More" :secondary-link="route('about')" />

    <!-- About Preview Section -->
    <section class="about-preview-section">
        <div class="container">
            <div class="row align-items-center">
                @if ($about)
                    <div class="col-lg-6 mb-4 mb-lg-0">
                        <div class="about-image-wrapper">
                            <div class="about-image-overlay"></div>
                            <img src="{{ asset($about->image) }}" alt="About UCR"
                                class="img-fluid about-preview-img">
                            {{-- <div class="about-stats">
                                <div class="stat-item">
                                    <div class="stat-number">2500+</div>
                                    <div class="stat-label">Runners</div>
                                </div>
                            </div> --}}
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <div class="section-tag">WHO WE ARE</div>
                        <h2 class="section-title">{{ $about->title }}</h2>
                        <div class="section-divider"></div>
                        <div class="">
                            {!! $about->meta_title !!}
                        </div>
                        <a href="{{ route('about') }}" class="btn btn-outline-custom mt-3">Read More <i
                                class="bi bi-arrow-right ms-2"></i></a>
                    </div>
                @else
                    <div class="col-lg-12">
                        <h4>About Us</h4>
                    </div>
                @endif
                {{-- <div class="col-lg-6">
                    <div class="section-tag">WHO WE ARE</div>
                    <h2 class="section-title">Building Bangladesh's<br>Strongest Running<br><span
                            class="text-gradient">Community</span></h2>
                    <div class="section-divider"></div>
                    <p class="section-description">Ultra Camp Runners is more than just a running club. We're a movement
                        dedicated to transforming lives through the power of endurance running. From first-time 5K
                        participants to seasoned ultra-marathoners, we provide the support, training, and community you need
                        to achieve your goals.</p>
                    <p class="section-description">Our expert coaches, world-class events, and passionate community create
                        an environment where every runner can thrive and push beyond their perceived limits.</p>
                    <a href="about.html" class="btn btn-outline-custom mt-3">Read Our Story <i
                            class="bi bi-arrow-right ms-2"></i></a>
                </div> --}}
            </div>
        </div>
    </section>

    <!-- Upcoming Events Section -->
    <section class="events-section">
        <div class="container">
            <div class="row mb-5">
                <div class="col-lg-8">
                    <div class="section-tag">Latest event</div>
                    <h2 class="section-title">Featured <span class="text-gradient">Events</span></h2>
                    <div class="section-divider"></div>
                    <p class="section-description">Join us for our upcoming races and challenge yourself to reach new
                        heights.</p>
                </div>
                <div class="col-lg-4 text-lg-end align-self-end">
                    <a href="{{ route('events') }}" class="btn btn-outline-custom">View All Events <i
                            class="bi bi-arrow-right ms-2"></i></a>
                </div>
            </div>

            <div class="row g-4">

                <!-- Event Card 1 -->
                @foreach ($events as $event)
                    <div class="col-md-6 col-lg-4">
                        <div class="event-card">
                            <div class="event-image">
                                <img src="{{ asset($event->image) }}" alt="Trail Ultra">
                                {{-- <div class="event-badge">FEATURED</div> --}}
                            </div>
                            <div class="event-content">
                                <div class="event-date">
                                    <i class="bi bi-calendar-event"></i> {{ $event->date->format('d-M-Y') }}
                                </div>
                                <h3 class="event-title">{{ $event->name }}</h3>
                                <div class="event-location">
                                    <i class="bi bi-geo-alt"></i> {{ $event->location }}
                                </div>
                                <p class="event-description">{{ Str::limit($event->desc, 150) }}</p>
                                <div class="event-footer">
                                    {{-- <div class="event-distance">50 KM</div> --}}
                                    <a href="{{ route('cart', $event->slug) }}" class="btn btn-event">Register <i
                                            class="bi bi-arrow-right"></i></a>
                                </div>
                            </div>
                        </div>
                    </div>
                @endforeach
                {{-- <div class="col-md-6 col-lg-4">
                    <div class="event-card">
                        <div class="event-image">
                            <img src="https://images.unsplash.com/photo-1513593771513-7b58b6c4af38?w=600" alt="Trail Ultra">
                            <div class="event-badge">FEATURED</div>
                        </div>
                        <div class="event-content">
                            <div class="event-date">
                                <i class="bi bi-calendar-event"></i> March 15, 2026
                            </div>
                            <h3 class="event-title">Dhaka Trail Ultra 50K</h3>
                            <div class="event-location">
                                <i class="bi bi-geo-alt"></i> Gazipur, Dhaka
                            </div>
                            <p class="event-description">Experience the ultimate trail running challenge through scenic
                                Bangladesh landscapes.</p>
                            <div class="event-footer">
                                <div class="event-distance">50 KM</div>
                                <a href="contact.html" class="btn btn-event">Register <i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Event Card 2 -->
                <div class="col-md-6 col-lg-4">
                    <div class="event-card">
                        <div class="event-image">
                            <img src="https://images.unsplash.com/photo-1551632436-cbf8dd35adfa?w=600" alt="City Marathon">
                        </div>
                        <div class="event-content">
                            <div class="event-date">
                                <i class="bi bi-calendar-event"></i> April 22, 2026
                            </div>
                            <h3 class="event-title">Dhaka City Marathon</h3>
                            <div class="event-location">
                                <i class="bi bi-geo-alt"></i> Gulshan, Dhaka
                            </div>
                            <p class="event-description">Run through the heart of Dhaka in our annual city marathon event.
                            </p>
                            <div class="event-footer">
                                <div class="event-distance">42 KM</div>
                                <a href="contact.html" class="btn btn-event">Register <i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Event Card 3 -->
                <div class="col-md-6 col-lg-4">
                    <div class="event-card">
                        <div class="event-image">
                            <img src="https://images.unsplash.com/photo-1523384272385-4e2a833f9fd6?w=600" alt="Night Run">
                        </div>
                        <div class="event-content">
                            <div class="event-date">
                                <i class="bi bi-calendar-event"></i> May 10, 2026
                            </div>
                            <h3 class="event-title">Moonlight 10K Challenge</h3>
                            <div class="event-location">
                                <i class="bi bi-geo-alt"></i> Hatirjheel, Dhaka
                            </div>
                            <p class="event-description">A unique night running experience under the stars around
                                Hatirjheel.</p>
                            <div class="event-footer">
                                <div class="event-distance">10 KM</div>
                                <a href="contact.html" class="btn btn-event">Register <i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </div> --}}
            </div>
        </div>
    </section>

    <!-- Race Crew Preview Section -->
    {{-- <section class="team-preview-section">
        <div class="container">
            <div class="row mb-5">
                <div class="col-lg-12 text-center">
                    <div class="section-tag">MEET THE TEAM</div>
                    <h2 class="section-title">Our Expert <span class="text-gradient">Race Crew</span></h2>
                    <div class="section-divider mx-auto"></div>
                    <p class="section-description">Dedicated professionals committed to your running success</p>
                </div>
            </div>

            <div class="row g-4">
                <!-- Team Member 1 -->
                <div class="col-sm-6 col-lg-3">
                    <div class="team-card">
                        <div class="team-image">
                            <img src="https://images.unsplash.com/photo-1568602471122-7832951cc4c5?w=400" alt="Team Member">
                            <div class="team-overlay">
                                <div class="team-social">
                                    <a href="#"><i class="bi bi-facebook"></i></a>
                                    <a href="#"><i class="bi bi-instagram"></i></a>
                                    <a href="#"><i class="bi bi-linkedin"></i></a>
                                </div>
                            </div>
                        </div>
                        <div class="team-content">
                            <h4 class="team-name">Kamal Rahman</h4>
                            <p class="team-role">Head Coach</p>
                        </div>
                    </div>
                </div>

                <!-- Team Member 2 -->
                <div class="col-sm-6 col-lg-3">
                    <div class="team-card">
                        <div class="team-image">
                            <img src="https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=400" alt="Team Member">
                            <div class="team-overlay">
                                <div class="team-social">
                                    <a href="#"><i class="bi bi-facebook"></i></a>
                                    <a href="#"><i class="bi bi-instagram"></i></a>
                                    <a href="#"><i class="bi bi-linkedin"></i></a>
                                </div>
                            </div>
                        </div>
                        <div class="team-content">
                            <h4 class="team-name">Nadia Ahmed</h4>
                            <p class="team-role">Event Director</p>
                        </div>
                    </div>
                </div>

                <!-- Team Member 3 -->
                <div class="col-sm-6 col-lg-3">
                    <div class="team-card">
                        <div class="team-image">
                            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400"
                                alt="Team Member">
                            <div class="team-overlay">
                                <div class="team-social">
                                    <a href="#"><i class="bi bi-facebook"></i></a>
                                    <a href="#"><i class="bi bi-instagram"></i></a>
                                    <a href="#"><i class="bi bi-linkedin"></i></a>
                                </div>
                            </div>
                        </div>
                        <div class="team-content">
                            <h4 class="team-name">Rahim Hossain</h4>
                            <p class="team-role">Training Coordinator</p>
                        </div>
                    </div>
                </div>

                <!-- Team Member 4 -->
                <div class="col-sm-6 col-lg-3">
                    <div class="team-card">
                        <div class="team-image">
                            <img src="https://images.unsplash.com/photo-1544005313-94ddf0286df2?w=400" alt="Team Member">
                            <div class="team-overlay">
                                <div class="team-social">
                                    <a href="#"><i class="bi bi-facebook"></i></a>
                                    <a href="#"><i class="bi bi-instagram"></i></a>
                                    <a href="#"><i class="bi bi-linkedin"></i></a>
                                </div>
                            </div>
                        </div>
                        <div class="team-content">
                            <h4 class="team-name">Sabrina Islam</h4>
                            <p class="team-role">Nutrition Specialist</p>
                        </div>
                    </div>
                </div>
            </div>

            <div class="text-center mt-5">
                <a href="team.html" class="btn btn-outline-custom">Meet Full Team <i
                        class="bi bi-arrow-right ms-2"></i></a>
            </div>
        </div>
    </section> --}}

    <!-- Latest Blog Section -->
    <section class="blog-section">
        <div class="container">
            <div class="row mb-5">
                <div class="col-lg-12 text-center">
                    <div class="section-tag">INSIGHTS & STORIES</div>
                    <h2 class="section-title">Latest from the <span class="text-gradient">Blog</span></h2>
                    <div class="section-divider mx-auto"></div>
                </div>
            </div>

            <div class="row g-4">
                <!-- Blog Card 1 -->
                @foreach ($blogs as $blog)
                    <div class="{{ $loop->first ? 'col-12' : 'col-md-6' }}">
                        <div class="blog-card">
                            <div class="blog-image">
                                <img src="{{ asset($blog->image) }}" alt="Blog Post">
                                {{-- <div class="blog-category">{{ $blog->category->name ?? 'General' }}</div> --}}
                            </div>

                            <div class="blog-content">
                                <div class="blog-meta">
                                    <span><i class="bi bi-calendar3"></i>
                                        {{ $blog->created_at->format('M d, Y') }}</span>
                                    {{-- <span><i class="bi bi-person"></i>
                                                {{ $blog->author->name ?? 'Admin' }}</span> --}}
                                </div>

                                <h3 class="blog-title">{{ $blog->title }}</h3>
                                <p class="blog-excerpt">
                                    {{ Str::limit($blog->desc, 150) }}
                                </p>

                                {{-- <a href="{{ route('blog.show', $blog->slug) }}" class="blog-link">
                                            Read More <i class="bi bi-arrow-right"></i>
                                        </a> --}}
                                <a href="#" class="blog-link">
                                    Read More <i class="bi bi-arrow-right"></i>
                                </a>
                            </div>
                        </div>
                    </div>
                @endforeach
                {{-- <div class="col-lg-4">
                    <div class="blog-card">
                        <div class="blog-image">
                            <img src="https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=600" alt="Blog Post">
                            <div class="blog-category">Training</div>
                        </div>
                        <div class="blog-content">
                            <div class="blog-meta">
                                <span><i class="bi bi-calendar3"></i> Jan 28, 2026</span>
                                <span><i class="bi bi-person"></i> Kamal Rahman</span>
                            </div>
                            <h3 class="blog-title">10 Essential Tips for Your First Ultra Marathon</h3>
                            <p class="blog-excerpt">Preparing for your first ultra marathon can be daunting. Here's
                                everything you need to know to cross that finish line with confidence.</p>
                            <a href="blog.html" class="blog-link">Read More <i class="bi bi-arrow-right"></i></a>
                        </div>
                    </div>
                </div>

                <!-- Blog Card 2 -->
                <div class="col-lg-4">
                    <div class="blog-card">
                        <div class="blog-image">
                            <img src="https://images.unsplash.com/photo-1483721310020-03333e577078?w=600" alt="Blog Post">
                            <div class="blog-category">Nutrition</div>
                        </div>
                        <div class="blog-content">
                            <div class="blog-meta">
                                <span><i class="bi bi-calendar3"></i> Jan 25, 2026</span>
                                <span><i class="bi bi-person"></i> Sabrina Islam</span>
                            </div>
                            <h3 class="blog-title">Fueling Your Long Distance Runs: A Complete Guide</h3>
                            <p class="blog-excerpt">Proper nutrition can make or break your performance. Learn the science
                                behind optimal fueling strategies for endurance events.</p>
                            <a href="blog.html" class="blog-link">Read More <i class="bi bi-arrow-right"></i></a>
                        </div>
                    </div>
                </div>

                <!-- Blog Card 3 -->
                <div class="col-lg-4">
                    <div class="blog-card">
                        <div class="blog-image">
                            <img src="https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=600" alt="Blog Post">
                            <div class="blog-category">Community</div>
                        </div>
                        <div class="blog-content">
                            <div class="blog-meta">
                                <span><i class="bi bi-calendar3"></i> Jan 22, 2026</span>
                                <span><i class="bi bi-person"></i> Nadia Ahmed</span>
                            </div>
                            <h3 class="blog-title">How UCR Transformed My Running Journey</h3>
                            <p class="blog-excerpt">A personal story from one of our community members about pushing limits
                                and discovering strength through ultra running.</p>
                            <a href="blog.html" class="blog-link">Read More <i class="bi bi-arrow-right"></i></a>
                        </div>
                    </div>
                </div> --}}
            </div>

            <div class="text-center mt-5">
                <a href="{{ route('blog') }}" class="btn btn-outline-custom">View All Posts <i class="bi bi-arrow-right ms-2"></i></a>
            </div>
        </div>
    </section>

    <!-- Newsletter Section -->
    <section class="newsletter-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8 text-center">
                    <div class="newsletter-icon">
                        <i class="bi bi-envelope-open"></i>
                    </div>
                    <h2 class="newsletter-title">Stay in the <span class="text-gradient">Loop</span></h2>
                    <p class="newsletter-description">Get the latest updates on events, training tips, and community news
                        delivered straight to your inbox.</p>
                    <form class="newsletter-form">
                        <div class="input-group">
                            <input type="email" class="form-control" placeholder="Enter your email address" required>
                            <button class="btn btn-newsletter" type="submit">Subscribe</button>
                        </div>
                    </form>
                    <p class="newsletter-privacy">We respect your privacy. Unsubscribe anytime.</p>
                </div>
            </div>
        </div>
    </section>
@endsection
