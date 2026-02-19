@extends('frontend.partial.layout')
@section('content')
    {{-- <section class="page-header">
        <div class="container">
            <h1 class="page-title">UCR <span class="text-gradient">Race Crew</span></h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="index.html">Home</a></li>
                    <li class="breadcrumb-item active">Race Crew</li>
                </ol>
            </nav>
        </div>
    </section> --}}

    <!-- Page Header -->
    <x-bannar 
        :image="asset(banner())"
        title="UCR" 
        highlight="Race Crew" 
        :breadcrumbs="[
            ['label' => 'Home', 'url' => route('home')], 
            ['label' => 'Race Crew']]" 
    />

    <section class="team-section">
        <div class="container">
            <div class="row mb-5">
                <div class="col-lg-12 text-center">
                    <div class="section-tag">THE EXPERTS</div>
                    <h2 class="section-title">Meet Our <span class="text-gradient">Team</span></h2>
                    <div class="section-divider mx-auto"></div>
                    <p class="section-description">Passionate professionals dedicated to your running success</p>
                </div>
            </div>

            <div class="row g-4">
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

                <div class="col-sm-6 col-lg-3">
                    <div class="team-card">
                        <div class="team-image">
                            <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400" alt="Team Member">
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

                <div class="col-sm-6 col-lg-3">
                    <div class="team-card">
                        <div class="team-image">
                            <img src="https://images.unsplash.com/photo-1519085360753-af0119f7cbe7?w=400" alt="Team Member">
                            <div class="team-overlay">
                                <div class="team-social">
                                    <a href="#"><i class="bi bi-facebook"></i></a>
                                    <a href="#"><i class="bi bi-instagram"></i></a>
                                    <a href="#"><i class="bi bi-linkedin"></i></a>
                                </div>
                            </div>
                        </div>
                        <div class="team-content">
                            <h4 class="team-name">Farhan Chowdhury</h4>
                            <p class="team-role">Race Organizer</p>
                        </div>
                    </div>
                </div>

                <div class="col-sm-6 col-lg-3">
                    <div class="team-card">
                        <div class="team-image">
                            <img src="https://images.unsplash.com/photo-1487412720507-e7ab37603c6f?w=400"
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
                            <h4 class="team-name">Tasnim Rahman</h4>
                            <p class="team-role">Social Media Manager</p>
                        </div>
                    </div>
                </div>

                <div class="col-sm-6 col-lg-3">
                    <div class="team-card">
                        <div class="team-image">
                            <img src="https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400"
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
                            <h4 class="team-name">Imran Haque</h4>
                            <p class="team-role">Assistant Coach</p>
                        </div>
                    </div>
                </div>

                <div class="col-sm-6 col-lg-3">
                    <div class="team-card">
                        <div class="team-image">
                            <img src="https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400"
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
                            <h4 class="team-name">Ayesha Khan</h4>
                            <p class="team-role">Volunteer Coordinator</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="join-team-section">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-8 text-center">
                    <div class="section-tag">JOIN US</div>
                    <h2 class="section-title">Become Part of the <span class="text-gradient">Crew</span></h2>
                    <div class="section-divider mx-auto"></div>
                    <p class="section-description mb-4">We're always looking for passionate individuals to join our team.
                        Whether you're interested in coaching, event organization, or volunteering, there's a place for you
                        in the UCR family.</p>
                    <a href="contact.html" class="btn btn-hero-primary">Get In Touch</a>
                </div>
            </div>
        </div>
    </section>
@endsection
