@extends('company.partial.layout')
@section('title')
    Ticket
@endsection
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>Ticket Edit</h4>
        </div>
        <div class="card-body">
            <form action="{{ route('company.ticket.edit', $ticket->slug) }}" method="post">
                @csrf
                @method('PUT')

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
                                    <input type="hidden" name="event_id" value="{{ $ticket->event->id }}">
                                    <input type="hidden" name="slug" value="{{ $ticket->slug }}">
                                    <select name="category_id" class="form-control">
                                        @foreach($category as $cat)
                                            <option value="{{ $cat->id }}"
                                                {{ $ticket->category_id == $cat->id ? 'selected' : '' }}>
                                                {{ $cat->name }}
                                            </option>
                                        @endforeach
                                    </select>
                                </td>

                                <td>
                                    <select name="distance_id" class="form-control">
                                        @foreach($distances as $dis)
                                            <option value="{{ $dis->id }}"
                                                {{ $ticket->distance_id == $dis->id ? 'selected' : '' }}>
                                                {{ $dis->title }}
                                            </option>
                                        @endforeach
                                    </select>
                                </td>

                                <td>
                                    <input type="number" name="price" class="form-control"
                                        value="{{ $ticket->price }}">
                                </td>

                                <td>
                                    <input type="number" name="discount" class="form-control"
                                        value="{{ $ticket->discount }}">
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

@endsection
