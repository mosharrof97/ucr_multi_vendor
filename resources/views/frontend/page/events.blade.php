@extends('frontend.partial.layout')
@section('content')
    {{-- <!-- Page Header -->
    <section class="page-header">
        <div class="container">
            <h1 class="page-title">Our <span class="text-gradient">Events</span></h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="index.html">Home</a></li>
                    <li class="breadcrumb-item active">Events</li>
                </ol>
            </nav>
        </div>
    </section> --}}

    <!-- Page Header -->
    <x-bannar :image="asset(banner())" title="Our" highlight="Events" :breadcrumbs="[['label' => 'Home', 'url' => route('home')], ['label' => 'Events']]" />

    <!-- Upcoming Events Section -->
    <section class="events-listing-section">
        <div class="container">
            <div class="row mb-3">
                <div class="col-lg-12">
                    <div class="section-tag">UPCOMING RACES</div>
                    <h2 class="section-title">Challenge Yourself in <span class="text-gradient">2026</span></h2>
                    <div class="section-divider"></div>
                    <p class="section-description">Join us for these exciting running events across Bangladesh</p>
                </div>
            </div>

            <div class="row g-4">
                <!-- Event 1 -->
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


                {{-- <!-- Event 2 -->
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
                            <p class="event-description">Run through the heart of Dhaka in our annual city marathon event. A full 42K marathon with scenic routes through the capital.</p>
                            <div class="event-footer">
                                <div class="event-distance">42 KM</div>
                                <a href="contact.html" class="btn btn-event">Register <i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Event 3 -->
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
                            <p class="event-description">A unique night running experience under the stars around Hatirjheel. Perfect for beginners and experienced runners alike.</p>
                            <div class="event-footer">
                                <div class="event-distance">10 KM</div>
                                <a href="contact.html" class="btn btn-event">Register <i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Event 4 -->
                <div class="col-md-6 col-lg-4">
                    <div class="event-card">
                        <div class="event-image">
                            <img src="https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=600" alt="Half Marathon">
                        </div>
                        <div class="event-content">
                            <div class="event-date">
                                <i class="bi bi-calendar-event"></i> June 5, 2026
                            </div>
                            <h3 class="event-title">Bandarban Hill Half Marathon</h3>
                            <div class="event-location">
                                <i class="bi bi-geo-alt"></i> Bandarban
                            </div>
                            <p class="event-description">Conquer the hills of Bandarban in this challenging half marathon featuring stunning mountain views and tough terrain.</p>
                            <div class="event-footer">
                                <div class="event-distance">21 KM</div>
                                <a href="contact.html" class="btn btn-event">Register <i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Event 5 -->
                <div class="col-md-6 col-lg-4">
                    <div class="event-card">
                        <div class="event-image">
                            <img src="https://images.unsplash.com/photo-1483721310020-03333e577078?w=600" alt="Charity Run">
                        </div>
                        <div class="event-content">
                            <div class="event-date">
                                <i class="bi bi-calendar-event"></i> July 20, 2026
                            </div>
                            <h3 class="event-title">Charity 5K Run for Hope</h3>
                            <div class="event-location">
                                <i class="bi bi-geo-alt"></i> Dhanmondi Lake, Dhaka
                            </div>
                            <p class="event-description">Run for a cause! All proceeds go to supporting underprivileged children's education across Bangladesh.</p>
                            <div class="event-footer">
                                <div class="event-distance">5 KM</div>
                                <a href="contact.html" class="btn btn-event">Register <i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Event 6 -->
                <div class="col-md-6 col-lg-4">
                    <div class="event-card">
                        <div class="event-image">
                            <img src="https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=600" alt="Ultra Trail">
                            <div class="event-badge">NEW</div>
                        </div>
                        <div class="event-content">
                            <div class="event-date">
                                <i class="bi bi-calendar-event"></i> August 15, 2026
                            </div>
                            <h3 class="event-title">Sylhet Ultra Trail 100K</h3>
                            <div class="event-location">
                                <i class="bi bi-geo-alt"></i> Sylhet Hills
                            </div>
                            <p class="event-description">Our most challenging event yet! A grueling 100K ultra trail through the beautiful tea gardens and hills of Sylhet.</p>
                            <div class="event-footer">
                                <div class="event-distance">100 KM</div>
                                <a href="contact.html" class="btn btn-event">Register <i class="bi bi-arrow-right"></i></a>
                            </div>
                        </div>
                    </div>
                </div> --}}
            </div>

            <!-- Pagination -->
            {{-- <div class="pagination-wrapper mt-5"> --}}
            <div class="mt-5">
                {{ $events->links() }}
                {{-- <nav aria-label="Event pagination">
                    <ul class="pagination justify-content-center">
                        <li class="page-item disabled">
                            <a class="page-link" href="#" tabindex="-1">Previous</a>
                        </li>
                        <li class="page-item active"><a class="page-link" href="#">1</a></li>
                        <li class="page-item"><a class="page-link" href="#">2</a></li>
                        <li class="page-item"><a class="page-link" href="#">3</a></li>
                        <li class="page-item">
                            <a class="page-link" href="#">Next</a>
                        </li>
                    </ul>
                </nav> --}}
            </div>
        </div>
    </section>

    <!-- Past Events Section -->
    {{-- <section class="past-events-section">
        <div class="container">
            <div class="row mb-5">
                <div class="col-lg-12">
                    <div class="section-tag">PAST EVENTS</div>
                    <h2 class="section-title">Previous <span class="text-gradient">Successes</span></h2>
                    <div class="section-divider"></div>
                </div>
            </div>

            <div class="row g-4">
                <!-- Past Event 1 -->
                <div class="col-md-6 col-lg-4">
                    <div class="past-event-card">
                        <img src="https://images.unsplash.com/photo-1452626038306-9aae5e071dd3?w=600" alt="Past Event" class="img-fluid">
                        <div class="past-event-content">
                            <h4>Winter Marathon 2025</h4>
                            <p><i class="bi bi-calendar3"></i> December 2025</p>
                            <p><i class="bi bi-people"></i> 850 Participants</p>
                        </div>
                    </div>
                </div>

                <!-- Past Event 2 -->
                <div class="col-md-6 col-lg-4">
                    <div class="past-event-card">
                        <img src="https://images.unsplash.com/photo-1513593771513-7b58b6c4af38?w=600" alt="Past Event" class="img-fluid">
                        <div class="past-event-content">
                            <h4>Autumn Trail Run 2025</h4>
                            <p><i class="bi bi-calendar3"></i> November 2025</p>
                            <p><i class="bi bi-people"></i> 620 Participants</p>
                        </div>
                    </div>
                </div>

                <!-- Past Event 3 -->
                <div class="col-md-6 col-lg-4">
                    <div class="past-event-card">
                        <img src="https://images.unsplash.com/photo-1551632436-cbf8dd35adfa?w=600" alt="Past Event" class="img-fluid">
                        <div class="past-event-content">
                            <h4>Summer Ultra 50K 2025</h4>
                            <p><i class="bi bi-calendar3"></i> August 2025</p>
                            <p><i class="bi bi-people"></i> 450 Participants</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section> --}}
@endsection
