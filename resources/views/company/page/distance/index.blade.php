@extends('company.partial.layout')
@section('title')
    Distance
@endsection
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>Add New Distance</h4>
        </div>
        <div class="card-body">
            <form action="{{ route('company.distance') }}" method="post">
                @csrf
                <div class="form-group">
                    <label for="title">Title</label>
                    <input type="text" name="title" id="title" class="form-control" value="{{ old('title') }}"
                        required>
                    @error('title')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group">
                    <label for="km">KM</label>
                    <input type="text" name="km" id="km" class="form-control" value="{{ old('km') }}" step="0.1" min="1" required>
                    @error('km')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>
                <div class="form-group text-end">
                    <input type="submit" value="Submit" class="btn btn-primary">
                </div>
            </form>
        </div>
    </div>

    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>Distance</h4>
            <a href="{{ route('company.distance') }}" class="btn btn-primary">Add New Distance</a>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr>
                            <th>SL</th>
                            <th>Title</th>
                            <th>title key</th>
                            <th>km</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($distance as $key => $data)
                            <tr>
                                <td>{{ $key + 1 }}</td>
                                <td>{{ $data->title }}</td>
                                <td>{{ $data->title_key }}</td>
                                <td>{{ $data->km }}</td>
                                <td>
                                    <a href="{{ route('company.distance.edit', $data->slug) }}"
                                        class="btn btn-primary">Edit</a>
                                    <a href="{{ route('company.distance.delete', $data->slug) }}"
                                        class="btn btn-danger">Delete</a>
                                </td>
                            </tr>
                        @endforeach

                    </tbody>
                </table>
            </div>
        </div>
    </div>
@endsection
