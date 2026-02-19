@extends('company.partial.layout')
@section('title')
    Coupon
@endsection
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>Add New coupon</h4>
        </div>
        <div class="card-body">
            <form action="{{ route('company.coupon') }}" method="post">
                @csrf
                <div class="form-group">
                    <label for="name">Coupon name</label>
                    <input type="text" name="name" id="name" class="form-control" value="{{ old('name') }}"
                        required>
                    @error('name')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group">
                    <label for="code">Coupon Code</label>
                    <input type="text" name="code" id="code" class="form-control" value="{{ old('code') }}"
                        required>
                    @error('code')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group">
                    <label for="discount_type">Discount Type</label>
                    <select name="discount_type" id="discount_type" class="form-select">
                        <option value="">Select</option>
                        <option value="0">Flat</option>
                        <option value="1">Percentage</option>
                    </select>
                    @error('discount_type')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group">
                    <label for="discount">Discount(%)</label>
                    <input type="text" name="discount" id="discount" class="form-control" value="{{ old('discount') }}"
                        required>
                    @error('discount')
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
            <h4>coupon</h4>
            <a href="{{ route('company.coupon') }}" class="btn btn-primary">Add New coupon</a>
        </div>
        <div class="card-body">
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr>
                            <th>SL</th>
                            <th>Coupon name</th>
                            <th>coupon Code</th>
                            <th>Discount Type</th>
                            <th>Discount</th>
                            <th>User count</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($coupon as $key => $data)
                            <tr>
                                <td>{{ $key + 1 }}</td>
                                <td>{{ $data->name }}</td>
                                <td>{{ $data->code }}</td>
                                <td>{{ $data->discount_type }}</td>
                                <td>{{ $data->discount }}</td>
                                <td>{{ $data->order->count() }}</td>
                                <td>
                                    <a href="{{ route('company.coupon.edit', $data->slug) }}"
                                        class="btn btn-primary">Edit</a>
                                    <a href="{{ route('company.coupon.delete', $data->slug) }}"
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
