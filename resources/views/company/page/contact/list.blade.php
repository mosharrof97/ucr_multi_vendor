@extends('company.partial.layout')
@section('title')
    <h3>Contact List</h3>
@endsection
@section('content')
    <div class="card">
        <div class="card-header">
            <span class="card-title">Contact List</span>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr>
                            <th>SL</th>
                            <th>Name</th>
                            <th>Phone</th>
                            <th>Email</th>
                            <th>Subject</th>
                            <th>Category</th>
                            <th>Sub Category</th>
                            <th>Message</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($contacts as $key => $data)
                            <tr class="{{ $data->is_seen == false ? 'fw-bold' : '' }}">
                                <td>{{ $key + 1 }}</td>
                                <td>{{ $data->name }}</td>
                                <td>{{ $data->phone }}</td>
                                <td>{{ $data->email }}</td>
                                <td>{{ $data->subject }}</td>
                                <td>{{ $data->category }}</td>
                                <td>{{ $data->sub_category }}</td>
                                <td class="about-content">{{ $data->message }}</td>
                                <td>
                                    <a href="{{ route('company.show.contact', $data->id) }}" data-id="{{ $data->id }}"
                                        class="btn {{ $data->is_seen == false ? 'btn-primary' : 'btn-success' }} is_seen">view</a>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script>
        $(document).ready(function() {
            $('.is_seen').click(function() {
                var status = $(this).val();
                var id = $(this).data('id');
                console.log(id);
                console.log(status);


                $.ajax({
                    type: 'PUT',
                    url: "{{ route('company.update.contact') }}",
                    data: {
                        _token: '{{ csrf_token() }}',
                        id: id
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
