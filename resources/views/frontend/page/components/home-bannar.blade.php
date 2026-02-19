<section class="hero-section" style="background: 
        url({{ $image ?? asset( 'assets/backend/img/banner.png') }}) center/cover no-repeat,#0A0E27;">
    <div class="hero-overlay"></div>
    <div class="hero-content">
        <div class="container">
            <div class="row justify-content-center">
                <div class="col-lg-10 text-center">
                    <h1 class="hero-title animate-in">
                        {{ $title }}<br>
                        <span class="title-accent">{{ $highlight }}</span>
                    </h1>

                    <div class="hero-divider"></div>

                    <p class="hero-subtitle animate-in-delay-1">
                        {{ $subtitle }}
                    </p>

                    <p class="hero-description animate-in-delay-2">
                        {{ $description }}
                    </p>
                    @if ($primaryText)
                        <a href="{{ $primaryLink }}" class="btn btn-hero-primary animate-in-delay-3">
                            {{ $primaryText }}
                        </a>
                    @endif
                    @if ($secondaryText)
                        <a href="{{ $secondaryLink }}" class="btn btn-hero-secondary animate-in-delay-3">
                            {{ $secondaryText }}
                        </a>
                    @endif
                </div>
            </div>
        </div>
    </div>
    <div class="hero-scroll">
        <i class="bi bi-chevron-down"></i>
    </div>
</section>
