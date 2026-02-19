@extends('company.partial.layout')
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4>Ticket Create</h4>
        </div>
        <div class="card-body">
            <form action="{{ route('company.ticket.create', $event->slug) }}" method="post">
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
                                            <option value="{{ $cat->id }}">
                                                {{ $cat->name }}
                                            </option>
                                        @endforeach
                                    </select>
                                </td>

                                <td>
                                    <select name="distance_id" class="form-control">
                                        @foreach($distances as $dis)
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

@endsection
