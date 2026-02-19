@extends('company.partial.layout')
@section('title')
    Category
@endsection
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>Category Edit</h4>
        </div>
        <div class="card-body">
            <form action="{{ route('company.category.edit', $category->slug) }}" method="post">
                @csrf
                @method('PUT')
                <div class="form-group">
                    <label for="name">Category</label>
                    <input type="text" name="name" id="name" class="form-control" required
                        value="{{ $category->name }}">
                    @error('name')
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
