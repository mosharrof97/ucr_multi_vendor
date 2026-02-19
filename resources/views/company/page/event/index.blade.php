@extends('company.partial.layout')

@section('title')
    <span>Events</span>
@endsection
@section('content')
    <div class="container-xl">
        <div class="card">
            <div class="card-header d-flex justify-content-between">
                <h4 class="card-title">Event List</h4>
                <a href="{{ route('company.event.create') }}" class="btn btn-primary">Create Event</a>
            </div>

            <div class="card-body">
                @include('components.message')

                <div class="table-responsive">
                    <table class="table">
                        <thead>
                            <tr>
                                <th>Image</th>
                                <th>Name</th>
                                <th>Unique Id</th>
                                <th>Date</th>
                                <th>Location</th>
                                <th>Ticket</th>
                                <th>Active status</th>
                                <th>Status</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            @foreach ($events as $data)
                                <tr>
                                    <td>
                                        <img src="{{ asset($data->image) }}" alt="" width="30" height="30">
                                    </td>
                                    <td>{{ $data->name }}</td>
                                    <td>{{ $data->uniqueid }}</td>
                                    <td>{{ $data->date->format('d-M-y') }}</td>
                                    <td>{{ $data->location }}</td>
                                    <td>{{ count($data->ticket) }}</td>
                                    <td>
                                        @if ($data->is_active == false)
                                            <span class="badge text-bg-warning">In-Active</span>
                                        @else
                                            <span class="badge text-bg-success">Active</span>
                                        @endif
                                    </td>

                                    <td>
                                        @if ($data->status == 0)
                                            <span class="badge text-bg-warning">Draft</span>
                                        @elseif ($data->status == 1)
                                            <span class="badge text-bg-info">Unpublish</span>
                                        @else
                                            <span class="badge text-bg-success">Publish</span>
                                        @endif
                                    </td>
                                    <td>
                                        <a href="{{ route('company.ticket', $data->slug) }}"
                                            class="btn btn-success m-1">Ticket</a>
                                        <a href="{{ route('company.event.edit', $data->slug) }}"
                                            class="btn btn-primary m-1">Edit</a>

                                        <form action="{{ route('company.event.delete', $data->slug) }}" method="post">
                                            @csrf
                                            @method('delete')
                                            <input type="submit" class="btn btn-success m-1" value="Delete">
                                        </form>
                                    </td>
                                </tr>
                            @endforeach
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
@endsection
