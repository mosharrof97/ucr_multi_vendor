@extends('company.partial.layout')
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>Ticket Create</h4>
        </div>
        <div class="card-body">
            <form action="{{ route('company.ticket.create') }}" method="post">
                @csrf

                <div class="mb-3 position-relative">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Category</th>
                                <th>Distance</th>
                                <th>Price</th>
                                <th>Discount</th>
                            </tr>
                        </thead>
                        <tbody>                           
                            <tr>
                                <td>
                                    <input type="hidden" name="slug" value="{{ $event->slug }}">
                                    <select name="category_id" class="form-control">
                                        @foreach($category as $cat)
                                            <option value="">Select</option>
                                            <option value="{{ $cat->id }}">
                                                {{ $cat->name }}
                                            </option>
                                        @endforeach
                                    </select>
                                </td>

                                <td>
                                    <select name="distance_id" class="form-control">
                                        @foreach($distances as $dis)
                                            <option value="">Select</option>
                                            <option value="{{ $dis->id }}">
                                                {{ $dis->title }}
                                            </option>
                                        @endforeach
                                    </select>
                                </td>

                                <td>
                                    <input type="number" name="price" class="form-control" placeholder="0.00">
                                </td>

                                <td>
                                    <input type="number" name="discount" class="form-control" placeholder="0.00">
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>

                <div class="form-group text-end">
                    <input type="submit" value="Submit" class="btn btn-primary">
                </div>
            </form>
        </div>
    </div>

    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>Ticket</h4>
            <a href="" class="btn btn-primary">Add New Ticket</a>
        </div>
        <div class="card-body">
            <div class="">
                <h4><strong>Event:</strong> {{ $event->name }}</h4>
            </div>
            <div class="table-responsive">
                <table class="table align-middle">
                    <thead>
                        <tr>
                            <th>SL</th>
                            <th>Category</th>
                            <th>Distance</th>
                            <th>Price</th>
                            <th>Discount</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($ticket as $key => $data)
                            <tr>
                                <td>{{ $key + 1 }}</td>
                                <td>{{ $data->category->name }}</td>
                                <td>{{ $data->distance->title }}</td>
                                <td>{{ $data->price }}</td>
                                <td>{{ $data->discount }}</td>
                                <td>
                                    @if ($data->is_active)
                                        <span class="badge text-bg-success">Active</span>
                                    @else
                                        <span class="badge text-bg-danger">In-Active</span>
                                    @endif
                                </td>
                                <td>
                                    <a href="{{ route('company.ticket.edit', $data->slug) }}"
                                        class="btn btn-primary">Edit</a>
                                    <a href="{{ route('company.ticket.delete', $data->slug) }}"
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
