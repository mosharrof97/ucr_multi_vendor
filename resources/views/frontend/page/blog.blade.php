@extends('frontend.partial.layout')
@section('content')
    {{-- <section class="page-header">
        <div class="container">
            <h1 class="page-title">Blog & <span class="text-gradient">Articles</span></h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="index.html">Home</a></li>
                    <li class="breadcrumb-item active">Blog</li>
                </ol>
            </nav>
        </div>
    </section> --}}

    <!-- Page Header -->
    <x-bannar :image="asset(banner())" title="Blog &" highlight="Articles" :breadcrumbs="[['label' => 'Home', 'url' => route('home')], ['label' => 'Blog']]" />

    <section class="blog-listing-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-8">
                    <div class="row g-4">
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
                        {{-- <div class="col-12">
                                <div class="blog-card">
                                    <div class="blog-image">
                                        <img src="https://images.unsplash.com/photo-1476480862126-209bfaa8edc8?w=800"
                                            alt="Blog Post">
                                        <div class="blog-category">Training</div>
                                    </div>
                                    <div class="blog-content">
                                        <div class="blog-meta">
                                            <span><i class="bi bi-calendar3"></i> Jan 28, 2026</span>
                                            <span><i class="bi bi-person"></i> Kamal Rahman</span>
                                            <span><i class="bi bi-chat"></i> 12 Comments</span>
                                        </div>
                                        <h3 class="blog-title">10 Essential Tips for Your First Ultra Marathon</h3>
                                        <p class="blog-excerpt">Preparing for your first ultra marathon can be daunting.
                                            Here's
                                            everything you need to know to cross that finish line with confidence. From
                                            training
                                            schedules to nutrition strategies, we cover all the essentials.</p>
                                        <a href="#" class="blog-link">Read More <i class="bi bi-arrow-right"></i></a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="blog-card">
                                    <div class="blog-image">
                                        <img src="https://images.unsplash.com/photo-1483721310020-03333e577078?w=600"
                                            alt="Blog Post">
                                        <div class="blog-category">Nutrition</div>
                                    </div>
                                    <div class="blog-content">
                                        <div class="blog-meta">
                                            <span><i class="bi bi-calendar3"></i> Jan 25, 2026</span>
                                            <span><i class="bi bi-person"></i> Sabrina Islam</span>
                                        </div>
                                        <h3 class="blog-title">Fueling Your Long Distance Runs</h3>
                                        <p class="blog-excerpt">Proper nutrition can make or break your performance. Learn
                                            the
                                            science behind optimal fueling strategies.</p>
                                        <a href="#" class="blog-link">Read More <i class="bi bi-arrow-right"></i></a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="blog-card">
                                    <div class="blog-image">
                                        <img src="https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=600"
                                            alt="Blog Post">
                                        <div class="blog-category">Community</div>
                                    </div>
                                    <div class="blog-content">
                                        <div class="blog-meta">
                                            <span><i class="bi bi-calendar3"></i> Jan 22, 2026</span>
                                            <span><i class="bi bi-person"></i> Nadia Ahmed</span>
                                        </div>
                                        <h3 class="blog-title">How UCR Transformed My Running Journey</h3>
                                        <p class="blog-excerpt">A personal story about pushing limits and discovering
                                            strength
                                            through ultra running.</p>
                                        <a href="#" class="blog-link">Read More <i class="bi bi-arrow-right"></i></a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="blog-card">
                                    <div class="blog-image">
                                        <img src="https://images.unsplash.com/photo-1513593771513-7b58b6c4af38?w=600"
                                            alt="Blog Post">
                                        <div class="blog-category">Gear</div>
                                    </div>
                                    <div class="blog-content">
                                        <div class="blog-meta">
                                            <span><i class="bi bi-calendar3"></i> Jan 18, 2026</span>
                                            <span><i class="bi bi-person"></i> Farhan Chowdhury</span>
                                        </div>
                                        <h3 class="blog-title">Essential Gear for Ultra Marathons</h3>
                                        <p class="blog-excerpt">From shoes to hydration packs, here's what you need for your
                                            next ultra race.</p>
                                        <a href="#" class="blog-link">Read More <i class="bi bi-arrow-right"></i></a>
                                    </div>
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="blog-card">
                                    <div class="blog-image">
                                        <img src="https://images.unsplash.com/photo-1452626038306-9aae5e071dd3?w=600"
                                            alt="Blog Post">
                                        <div class="blog-category">Training</div>
                                    </div>
                                    <div class="blog-content">
                                        <div class="blog-meta">
                                            <span><i class="bi bi-calendar3"></i> Jan 15, 2026</span>
                                            <span><i class="bi bi-person"></i> Kamal Rahman</span>
                                        </div>
                                        <h3 class="blog-title">Building Mental Toughness for Ultras</h3>
                                        <p class="blog-excerpt">The mind game is real. Discover strategies to push through
                                            when
                                            your body wants to quit.</p>
                                        <a href="#" class="blog-link">Read More <i class="bi bi-arrow-right"></i></a>
                                    </div>
                                </div>
                            </div> --}}
                    </div>
                    <div class="pagination-wrapper mt-5">
                        {{ $blogs->links() }}
                    </div>
                    {{-- <div class="pagination-wrapper mt-5">
                        <nav aria-label="Blog pagination">
                            <ul class="pagination">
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
                        </nav>
                    </div> --}}
                </div>

                <div class="col-lg-4">
                    <div class="blog-sidebar">
                        <div class="sidebar-widget">
                            <h5 class="widget-title">Recent Posts</h5>
                            <ul class="recent-posts">
                                @foreach ($latestBlogs as $blog )
                                    <li>
                                    <a href="#">
                                        <div class="post-thumb">
                                            <img src="{{ asset($blog->image) }}"
                                                alt="Post">
                                        </div>
                                        <div class="post-info">
                                            <h6>{{ $blog->title }}s</h6>
                                            <span>{{ $blog->created_at->format('M d, Y') }}</span>
                                        </div>
                                    </a>
                                </li>
                                @endforeach
                                
                                {{-- <li>
                                    <a href="#">
                                        <div class="post-thumb">
                                            <img src="https://images.unsplash.com/photo-1483721310020-03333e577078?w=100"
                                                alt="Post">
                                        </div>
                                        <div class="post-info">
                                            <h6>Fueling Your Long Runs</h6>
                                            <span>Jan 25, 2026</span>
                                        </div>
                                    </a>
                                </li>
                                <li>
                                    <a href="#">
                                        <div class="post-thumb">
                                            <img src="https://images.unsplash.com/photo-1552674605-db6ffd4facb5?w=100"
                                                alt="Post">
                                        </div>
                                        <div class="post-info">
                                            <h6>My UCR Journey</h6>
                                            <span>Jan 22, 2026</span>
                                        </div>
                                    </a>
                                </li> --}}
                            </ul>
                        </div>

                        <div class="sidebar-widget">
                            <h5 class="widget-title">Categories</h5>
                            <ul class="category-widget">
                                <li><a href="#">Training <span>(12)</span></a></li>
                                <li><a href="#">Nutrition <span>(8)</span></a></li>
                                <li><a href="#">Community <span>(15)</span></a></li>
                                <li><a href="#">Gear <span>(6)</span></a></li>
                                <li><a href="#">Events <span>(20)</span></a></li>
                            </ul>
                        </div>

                        <div class="sidebar-widget">
                            <h5 class="widget-title">Tags</h5>
                            <div class="tag-cloud">
                                <a href="#">Marathon</a>
                                <a href="#">Ultra</a>
                                <a href="#">Training</a>
                                <a href="#">Nutrition</a>
                                <a href="#">Running</a>
                                <a href="#">Trail</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>
@endsection
