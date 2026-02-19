@extends('frontend.partial.layout')
@section('content')

    <x-bannar :image="asset(banner())" title="Search" highlight="Application" :breadcrumbs="[['label' => 'Home', 'url' => route('home')], ['label' => 'Search Application']]" />

    <div class="container mt-5" style="min-height:73vh;">

        <!-- Search Form -->
        <div class="contact-form-wrapper">
            <h3 class="form-title">Search Application</h3>
            <div class="panel-body">
                <form action="{{ route('applied.event.list') }}" method="get" class="contact-form">
                    <div class="form-group">
                        <label for="phone">Applied Phone</label>
                        <input type="text" class="form-control" name="phone" id="phone" value="{{ request('phone') }}"
                            placeholder="Enter phone number" pattern="01[0-9]{9}"
                            title="Please enter a valid 11 digit phone number (e.g. 01774586920)" required>
                    </div>

                    <div class="form-group text-end">
                        <button type="submit" class="btn btn-submit">Search <i class="bi bi-send ms-2"></i></button>
                    </div>
                </form>
            </div>
        </div>

        <!-- Results -->
        @if ($applies->isNotEmpty())
            <div class="card" style="margin-top:20px;">
                <div class="card-heading">
                    <h4 class="card-title">Apply List</h4>
                </div>

                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-bordered table-striped">
                            <thead>
                                <tr>
                                    <th>SL</th>
                                    <th style="min-width:130px;">Apply Date</th>
                                    <th>Event Name</th>
                                    <th>Name</th>
                                    <th>Phone</th>
                                    <th>Email</th>
                                    <th>Active Status / Payment Status</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($applies as $key => $data)
                                    <tr>
                                        <td>{{ $key + 1 }}</td>
                                        <td>{{ $data->created_at->format('d-M-y') }}</td>
                                        <td>{{ $data->event->name }}</td>
                                        <td>{{ $data->firstName . ' ' . $data->lastName }}</td>
                                        <td>{{ $data->phone }}</td>
                                        <td>{{ $data->email }}</td>

                                        <td>
                                            <span class="label label-info">
                                                {{ $data->is_active ? 'Active' : 'Inactive' }}
                                            </span>

                                            @if ($data->payment_status == '0')
                                                <span class="label label-danger">No Payment</span>
                                            @elseif ($data->payment_status == '1')
                                                <span class="label label-primary">Pending</span>
                                            @elseif ($data->payment_status == '2')
                                                <span class="label label-success">Complete</span>
                                            @elseif ($data->payment_status == '3')
                                                <span class="label label-warning">Incomplete</span>
                                            @else
                                                <span class="label label-danger">Failed</span>
                                            @endif
                                        </td>

                                        <td style="width:100px">
                                            <a href="{{ route('applied.show', $data->slug) }}"
                                                class="btn btn-success btn-xs">View</a>
                                        </td>
                                    </tr>
                                @endforeach
                            </tbody>
                        </table>

                    </div>
                </div>
            </div>
        @elseif(request()->filled('phone'))
            <div class="alert alert-warning" style="margin-top:20px;">
                কোনো আবেদন পাওয়া যায়নি।
            </div>
        @endif

    </div>


@endsection
