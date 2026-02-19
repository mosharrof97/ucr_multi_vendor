@extends('frontend.partial.layout')
@section('content')
    <!-- Page Header -->
    <x-bannar :image="asset(banner())" title="About" highlight="UCR Runners" :breadcrumbs="[['label' => 'Home', 'url' => route('home')], ['label' => 'About Us']]" />

    <!-- About Content Section -->
    <section class="about-content-section">
        <div class="container">
            <div class="row align-items-center g-5">
                @if ($about)
                    <div class="col-lg-12">
                        <div class="about-main-image">
                            <img src="{{ asset( $about->image ?? '') }}" alt="About UCR"
                                class="img-fluid">
                            {{-- <div class="image-badge">
                                <div class="badge-content">
                                    <div class="badge-year">2018</div>
                                    <div class="badge-text">EST.</div>
                                </div>
                            </div> --}}
                        </div>
                    </div>
                    <div class="col-lg-12">
                        <div class="section-tag">WHO WE ARE</div>
                        <h2 class="section-title">{{ $about->title ??'' }}</h2>
                        <div class="section-divider"></div>
                        <div class="">
                            {!! $about->desc ?? '' !!}
                        </div>
                        <a href="{{ route('about') }}" class="btn btn-outline-custom mt-3">Read More <i
                                class="bi bi-arrow-right ms-2"></i></a>
                    </div>
                @else
                    <div class="col-lg-12">No About</div>
                @endif
                
            </div>
        </div>
    </section>

    {{-- <!-- Why Choose Us Section -->
    <section class="why-choose-section">
        <div class="container">
            <div class="row mb-5">
                <div class="col-lg-12 text-center">
                    <div class="section-tag">WHY CHOOSE US</div>
                    <h2 class="section-title">What Makes Us <span class="text-gradient">Different</span></h2>
                    <div class="section-divider mx-auto"></div>
                    <p class="section-description">Join thousands of runners who have chosen UCR as their running family</p>
                </div>
            </div>

            <div class="row g-4">
                <!-- Feature 1 -->
                <div class="col-md-6 col-lg-3">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-people"></i>
                        </div>
                        <h3 class="feature-title">Strong Community</h3>
                        <p class="feature-description">Join a passionate community of 2,500+ runners who support, motivate,
                            and inspire each other every step of the way.</p>
                    </div>
                </div>

                <!-- Feature 2 -->
                <div class="col-md-6 col-lg-3">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-award"></i>
                        </div>
                        <h3 class="feature-title">Expert Coaching</h3>
                        <p class="feature-description">Learn from certified coaches with years of ultra marathon experience
                            who provide personalized training plans.</p>
                    </div>
                </div>

                <!-- Feature 3 -->
                <div class="col-md-6 col-lg-3">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-calendar-event"></i>
                        </div>
                        <h3 class="feature-title">World-Class Events</h3>
                        <p class="feature-description">Participate in professionally organized races across Bangladesh, from
                            5K fun runs to challenging 100K ultras.</p>
                    </div>
                </div>

                <!-- Feature 4 -->
                <div class="col-md-6 col-lg-3">
                    <div class="feature-card">
                        <div class="feature-icon">
                            <i class="bi bi-heart-pulse"></i>
                        </div>
                        <h3 class="feature-title">Holistic Approach</h3>
                        <p class="feature-description">Complete support including nutrition guidance, injury prevention,
                            mental coaching, and recovery strategies.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Achievements Section -->
    <section class="achievements-section">
        <div class="container">
            <div class="row mb-5">
                <div class="col-lg-12 text-center">
                    <div class="section-tag">OUR ACHIEVEMENTS</div>
                    <h2 class="section-title">Success by the <span class="text-gradient">Numbers</span></h2>
                    <div class="section-divider mx-auto"></div>
                </div>
            </div>

            <div class="row g-4">
                <!-- Stat 1 -->
                <div class="col-md-6 col-lg-3">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="bi bi-calendar-check"></i>
                        </div>
                        <div class="stat-number">8+</div>
                        <div class="stat-label">Years Active</div>
                        <p class="stat-description">Consistently organizing quality events since 2018</p>
                    </div>
                </div>

                <!-- Stat 2 -->
                <div class="col-md-6 col-lg-3">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="bi bi-trophy"></i>
                        </div>
                        <div class="stat-number">150+</div>
                        <div class="stat-label">Events Organized</div>
                        <p class="stat-description">From local 5Ks to international ultra marathons</p>
                    </div>
                </div>

                <!-- Stat 3 -->
                <div class="col-md-6 col-lg-3">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="bi bi-person-check"></i>
                        </div>
                        <div class="stat-number">2500+</div>
                        <div class="stat-label">Active Members</div>
                        <p class="stat-description">Runners who train with us regularly</p>
                    </div>
                </div>

                <!-- Stat 4 -->
                <div class="col-md-6 col-lg-3">
                    <div class="stat-card">
                        <div class="stat-icon">
                            <i class="bi bi-flag"></i>
                        </div>
                        <div class="stat-number">10,000+</div>
                        <div class="stat-label">Finishers</div>
                        <p class="stat-description">Runners who crossed our finish lines</p>
                    </div>
                </div>
            </div>
        </div>
    </section> --}}

    <!-- Call to Action Section -->
    <section class="cta-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8 text-center">
                    <h2 class="cta-title">Ready to Start Your <span class="text-gradient">Running Journey?</span></h2>
                    <p class="cta-description">Join UCR Runners today and become part of Bangladesh's most
                        passionate running community. Whether you're a beginner or a seasoned ultra runner, there's a place
                        for you here.</p>
                    <div class="cta-buttons">
                        <a href="{{ route('contact') }}" class="btn btn-hero-primary">Join the Community</a>
                        <a href="{{ route('events') }}" class="btn btn-hero-secondary">View Events</a>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
