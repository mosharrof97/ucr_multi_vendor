@extends('company.partial.layout')
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between">
            <div class="card-title">User List</div>
            <a href="{{ route('company.user.create') }}" class="btn btn-primary">Create New User</a>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered">
                    <thead>

                        <tr>
                            <th>#</th>
                            <th>Image</th>
                            <th>Name</th>
                            <th>Role</th>
                            <th>Phone</th>
                            <th>Email</th>
                            <th>status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($users as $key => $data)
                            <tr>
                                <th scope="row">{{ $key + 1 }}</th>
                                <td><img src="{{ $data->image !== null ? asset( $data->image) : asset('assets/img/avatar.png') }}"
                                        alt="image profile" class="rounded" width="35" /> </td>
                                <td>{{ $data->name }}</td>
                                <td>{{ $data->role_name }}</td>
                                <td>{{ $data->phone }}</td>
                                <td>{{ $data->email }}</td>
                                <td>{{ $data->status }}</td>
                                <td>
                                    <a href="{{ route('company.user.edit', $data->id) }}" class="btn btn-primary">Edit</a>
                                    <a href="#" class="btn btn-danger">Delete</a>
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </div>
    </div>
@endsection
