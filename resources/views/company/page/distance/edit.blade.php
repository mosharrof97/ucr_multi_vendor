@extends('company.partial.layout')
@section('title')
    Distance
@endsection
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>Distance Edit</h4>
        </div>
        <div class="card-body">
            <form action="{{ route('company.distance.edit', $distance->slug) }}" method="post">
                @csrf
                @method('PUT')
                <div class="form-group">
                    <label for="title">Title</label>
                    <input type="text" name="title" id="title" class="form-control" required
                        value="{{ $distance->title }}">
                    @error('title')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group">
                    <label for="km">KM</label>
                    <input type="number" name="km" id="km" class="form-control" required
                        value="{{ $distance->km }}" step="0.1" min="1">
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
@endsection
