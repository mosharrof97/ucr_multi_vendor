@extends('company.partial.layout')
@section('title')
    <h3>Order Update</h3>
@endsection
@section('content')
    <div class="card">
        <div class="card-header">
            <span class="card-title">Order Update</span>
        </div>
        <div class="card-body">
            <form action="{{ route('company.order.edit', $order->slug) }}" method="post">
                @csrf
                @method('put')
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="is_active"> Active Status </label>
                            <select name="is_active" id="is_active" class="form-select">
                                <option value="1" {{ $order->is_active == true ? 'selected' : '' }}>Active</option>
                                <option value="0" {{ $order->is_active == false ? 'selected' : '' }}>In-Active</option>
                            </select>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-group">
                            <label for="payment_status"> Payment Status </label>
                            <select name="payment_status" id="payment_status" class="form-select">
                                <option value="0" {{ $order->payment_status == '0' ? 'selected' : '' }}>No Payment
                                </option>
                                <option value="1" {{ $order->payment_status == '1' ? 'selected' : '' }}>Pending
                                </option>
                                <option value="2" {{ $order->payment_status == '2' ? 'selected' : '' }}>Complete
                                </option>
                                <option value="3" {{ $order->payment_status == '3' ? 'selected' : '' }}>InComplete
                                </option>
                                <option value="4" {{ $order->payment_status == '4' ? 'selected' : '' }}>Failed</option>
                            </select>
                        </div>
                    </div>

                    <div class="col-12">
                        <input type="submit" class="btn btn-primary" value="Submit">
                    </div>
                </div>
            </form>
        </div>
    </div>

    <script>
        $(document).ready(function() {
            $('.is_seen').click(function() {
                var status = $(this).val();
                var slug = $(this).data('id');
                console.log(id);
                console.log(status);


                $.ajax({
                    type: 'PUT',
                    url: "{{ route('company.order.seen') }}",
                    data: {
                        _token: '{{ csrf_token() }}',
                        slug: slug
                    },

                    success: function(response) {
                        console.log(response);
                        showToast(response, 'success');
                    },
                    error: function(xhr, status, error) {
                        console.log(error);
                    }
                });
            });


            postContent('.about-content', 75)

            function postContent(selector, length) {
                $(selector).each(function() {
                    let fullText = $(this).html().trim();
                    let maxLength = length;

                    if (fullText.length > maxLength) {
                        let truncatedText = fullText.substring(0, maxLength) + '......';
                        $(this).html(truncatedText);
                    }
                });
            }

        });
    </script>
@endsection
