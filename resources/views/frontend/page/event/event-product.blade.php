@extends('frontend.partial.layout')
@section('content')
    <x-bannar :image="asset(banner())" title="Card" highlight="Page" :breadcrumbs="[['label' => 'Home', 'url' => route('home')], ['label' => 'Card']]" />
    
    <style>
        .event-img {
            height: 400px;
            width: 100%;
            object-fit: cover;   /* image crop হবে, stretch না */
            object-position: center;
            border-radius: 12px;
        }

        @media (max-width: 768px) {
            .event-img {
                height: 250px;
            }
        }
    </style>

    <div class="container py-5">
        <div class="row">
            <div class="col-md-8">
                <img src="{{ asset($event->image) }}" class="img-fluid rounded event-img">
                <div class="mt-3">
                    <h2 style="font-size: 22px; ">{{ $event->name }}</h2>
                    <p style="font-size: 14px">{{ $event->desc }}</p>
                </div>
            </div>

            <div class="col-md-4">

                <form method="POST" action="{{ route('cart.add') }}">
                    @csrf

                    <input type="hidden" name="event_id" value="{{ $event->id }}">
                    <input type="hidden" name="event_slug" value="{{ $event->slug }}">
                    <input type="hidden" name="ticket_id" id="ticket_id">

                    {{-- CATEGORY --}}
                    <div class="mb-3">
                        <label>Category</label>
                        <select id="category" class="form-control">
                            <option value="">Select</option>
                            @foreach ($event->ticket->unique('category_id') as $t)
                                <option value="{{ $t->category_id }}">
                                    {{ $t->category->name }}
                                </option>
                            @endforeach
                        </select>
                    </div>

                    {{-- DISTANCE --}}
                    <div class="mb-3">
                        <label>Distance</label>
                        <select id="distance" class="form-control">
                            <option value="">Select</option>
                        </select>
                    </div>

                    <h4 id="price">৳ 0</h4>

                    <button class="btn btn-primary w-100 mt-3" disabled id="addBtn">
                        Add to Cart
                    </button>
                </form>
            </div>
        </div>
    </div>

    <script>
        const tickets = @json($event->ticket);

        $('#category').change(function() {
            let cat = $(this).val();
            $('#distance').html('<option>Select</option>');

            tickets.filter(t => t.category_id == cat).forEach(t => {
                $('#distance').append(
                    `<option value="${t.distance_id}" data-id="${t.id}">
                ${t.distance.title}
            </option>`
                );
            });
        });

        $('#distance').change(function() {
            let ticketId = $(this).find(':selected').data('id');
            let ticket = tickets.find(t => t.id == ticketId);

            $('#ticket_id').val(ticketId);
            $('#price').text('৳ ' + (ticket.price - ticket.discount));
            $('#addBtn').prop('disabled', false);
        });
    </script>
@endsection
