@extends('admin.partial.layout')
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between">
            <div class="card-title">Company Info</div>
            <a href="{{ route('admin.company.create') }}" class="btn btn-primary">Add new company</a>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table">
                    <thead>
                        <th>Name</th>
                        <th>Username</th>
                        <th>Phone</th>
                        <th>Email</th>
                        <th>Address</th>
                        <th>Logo</th>
                        <th>Action</th>
                    </thead>
                    <tbody>

                        @forelse ($company as $data)
                            <tr>
                                <td>{{ $data->name }}</td>
                                <td>{{ $data->username }}</td>
                                <td>{{ $data->phone }}</td>
                                <td>{{ $data->email }}</td>
                                <td>{{ $data->address }}</td>
                                <td><img src="{{ asset($data->logo) }}" alt="No Image"
                                        style=" max-width: 70px; max-height: 70px; border:2px solid rgb(199, 199, 199); padding:5px;">
                                </td>
                                <td>
                                    <a href="#" class="btn btn-primary">Edit</a>
                                </td>
                            </tr>
                        @empty

                            <tr>
                                <td colspan="8">
                                    <h4 class="text-center text-danger">No data</h4>
                                </td>
                            </tr>
                        @endforelse

                    </tbody>
                </table>
            </div>
        </div>
    </div>
@endsection
