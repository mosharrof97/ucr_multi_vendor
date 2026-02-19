@extends('frontend.partial.layout')
@section('content')
    <!-- Page Header -->
    <x-bannar :image="asset(banner())" title="Card" highlight="Page" :breadcrumbs="[['label' => 'Home', 'url' => route('home')], ['label' => 'Card']]" />

    <div class="container my-5">
        <div class="row justify-content-center">
            <div class="col-md-6">

                <div class="card shadow">
                    <img src="{{ asset($event->image) }}" class="card-img-top">

                    <div class="card-body">
                        <h3 class="card-title">{{ $event->name }}</h3>
                        <p class="text-muted">{{ $event->date->format('d M Y') }}</p>

                        <hr>

                        {{-- CATEGORY --}}
                        <div class="mb-3">
                            <label class="form-label">Category</label>
                            <select id="category" class="form-control">
                                <option value="">Select Category</option>
                                @foreach ($event->ticket->unique('category_id') as $ticket)
                                    <option value="{{ $ticket->category_id }}">
                                        {{ $ticket->category->name }}
                                    </option>
                                @endforeach
                            </select>
                        </div>

                        {{-- DISTANCE --}}
                        <div class="mb-3">
                            <label class="form-label">Distance</label>
                            <select id="distance" class="form-control">
                                <option value="">Select Distance</option>
                            </select>
                        </div>

                        {{-- PRICE --}}
                        <div class="mb-3">
                            <h4>
                                Price:
                                <span id="price" class="text-success">৳ 0</span>
                            </h4>
                        </div>

                        <button class="btn btn-primary w-100">
                            Proceed to Register
                        </button>
                    </div>
                </div>

            </div>
        </div>
    </div>

    {{-- DATA --}}
    <script>
        const tickets = @json($event->ticket);
    </script>

    {{-- SCRIPT --}}
    <script>
        $('#category').on('change', function() {
            let categoryId = $(this).val();
            $('#distance').html('<option value="">Select Distance</option>');
            $('#price').text('৳ 0');

            tickets.forEach(ticket => {
                if (ticket.category_id == categoryId) {
                    $('#distance').append(
                        `<option value="${ticket.distance_id}" data-price="${ticket.price}">
                        ${ticket.distance.title}
                    </option>`
                    );
                }
            });
        });

        $('#distance').on('change', function() {
            let price = $(this).find(':selected').data('price');
            $('#price').text('৳ ' + price);
        });
    </script>
@endsection
