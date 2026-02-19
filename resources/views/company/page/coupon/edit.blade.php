@extends('company.partial.layout')
@section('title')
    coupon
@endsection
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>coupon Edit</h4>
        </div>
        <div class="card-body">
            <form action="{{ route('company.coupon.edit', $coupon->slug) }}" method="post">
                @csrf
                @method('PUT')
                <div class="form-group">
                    <label for="name">coupon</label>
                    <input type="text" name="name" id="name" class="form-control" required
                        value="{{ $coupon->name }}">
                    @error('name')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group">
                    <label for="code">Coupon Code</label>
                    <input type="text" name="code" id="code" class="form-control" value="{{ $coupon->code }}"
                        required>
                    @error('code')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group">
                    <label for="discount_type">Discount Type</label>
                    <select name="discount_type" id="discount_type" class="form-select">
                        <option value="0" {{ $coupon->discount_type == 0 ? 'selected' : '' }}>Flat</option>
                        <option value="1" {{ $coupon->discount_type == 1 ? 'selected' : '' }}>Percentage</option>
                    </select>
                    @error('discount_type')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group">
                    <label for="discount">Discount</label>
                    <input type="text" name="discount" id="discount" class="form-control"
                        value="{{ $coupon->discount }}" required>
                    @error('discount')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group">
                    <label for="is_active">Active Status</label>
                    <select name="is_active" id="is_active" class="form-select">
                        <option value="0" {{ $coupon->is_active == false ? 'selected' : '' }}>In-active</option>
                        <option value="1" {{ $coupon->is_active == true ? 'selected' : '' }}>Active</option>
                    </select>
                    @error('is_active')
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
