{{-- <section class="page-header">
    <div class="container">
        <h1 class="page-title">About <span class="text-gradient">Ultra Camp Runners</span></h1>
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb">
                <li class="breadcrumb-item"><a href="index.html">Home</a></li>
                <li class="breadcrumb-item active">About Us</li>
            </ol>
        </nav>
    </div>
</section> --}}

<section class="page-header" style="background: 
        linear-gradient(135deg, #0a0e27f2 0%, #1a1f3ad9 100%),
        url({{ $image ?? asset( 'assets/backend/img/banner.png') }}) center/cover no-repeat;">
    <div class="container">
        <h1 class="page-title">
            {{ $title }}
            @if ($highlight)
                <span class="text-gradient">{{ $highlight }}</span>
            @endif
        </h1>

        @if (!empty($breadcrumbs))
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    @foreach ($breadcrumbs as $breadcrumb)
                        @if ($loop->last)
                            <li class="breadcrumb-item active">
                                {{ $breadcrumb['label'] }}
                            </li>
                        @else
                            <li class="breadcrumb-item">
                                <a href="{{ $breadcrumb['url'] }}">
                                    {{ $breadcrumb['label'] }}
                                </a>
                            </li>
                        @endif
                    @endforeach
                </ol>
            </nav>
        @endif
    </div>
</section>
