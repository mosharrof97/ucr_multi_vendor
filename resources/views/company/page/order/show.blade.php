@extends('company.partial.layout')
@section('title')
    <h3>Contact List</h3>
@endsection
@section('content')
    <div class="container-md">
        <div class="card shadow ">
            <div class="card-body m-3">
                <div class="m-5" id="printArea">
                    <div class="text-center mb-3">
                        <img src="{{ getCompanyLogo() }}" alt="navbar brand" class="navbar-brand mb-2" width="100" />
                        <h2 class="text-center bold">{{ getCompany()->name }}</h2>
                        <h6 class="m-0 text-center"><b>Phone:</b> {{ getCompany()->phone }}</h6>
                        <h6 class="m-0 text-center"><b>Email:</b> {{ getCompany()->email }}</h6>
                    </div>
                    <div class="fw-bold text-primary">
                        <span>{{ $order->created_at->format('h:m A  d-M-Y') }}</span>
                    </div>
                    <div class="row mt-3">
                        <div class="col-sm-6 text-start">
                            <h4>{{ $order->firstName . ' ' . $order->lastName }} <span
                                    class="badge rounded-pill text-bg-info">{{ $order->is_active == true ? 'Active' : 'In-Active' }}</span>
                            </h4>
                            <h6><strong> Phone: </strong>{{ $order->phone }}</h6>
                            <h6><strong>Email: </strong>{{ $order->email }}</h6>
                            <h6><strong>Category: </strong>{{ $order->event->category_name }}</h6>
                            <h6><strong>Event Category: </strong>{{ $order->event->name }}</h6>
                            <h6><strong>Gender: </strong>{{ $order->gender }}</h6>
                            <h6><strong>T-Shirt: </strong>{{ $order->tshirt }}</h6>
                        </div>
                        <div class="col-sm-6">
                            @if ($order->event->category_name == 'Student' || $order->event->category_name == 'student')
                                @if (pathinfo($order->studentId, PATHINFO_EXTENSION) !== 'pdf')
                                    <img src="{{ asset($order->studentId) }}" alt="" style="max-width:250px">
                                @else
                                    <a href="{{ asset($order->studentId) }}" target="blank"><i class="far fa-file-pdf"
                                            style="color: #ee1111; font-size: 100px; width: 100%; text-align: right;"></i></a>
                                @endif
                            @elseif($order->event->category_name == 'Female' || $order->event->category_name == 'female')
                                @if (pathinfo($order->uploadNID, PATHINFO_EXTENSION) !== 'pdf')
                                    <img src="{{ asset($order->uploadNID) }}" alt="" style="max-width:250px">
                                @else
                                    <a href="{{ asset($order->uploadNID) }}" target="blank"><i class="far fa-file-pdf"
                                            style="color: #ee1111; font-size: 100px; width: 100%; text-align: right;"></i></a>
                                @endif
                            @endif
                        </div>
                    </div>

                    @if ($order->institute !== null)
                        <div class="row mt-3">
                            <div class="col-sm-6">
                                <h6><strong>Institute: </strong>{{ $order->institute }}</h6>
                            </div>
                            <div class="col-sm-6">
                                {{-- <img src="{{ asset($order->studentId) }}" alt="" style="max-width:250px"> --}}
                            </div>
                        </div>
                    @endif

                    @if ($order->nid !== null)
                        <div class="row mt-3">
                            <div class="col-sm-6">
                                <h6><strong>NID Number: </strong>{{ $order->nid }}</h6>
                            </div>
                            <div class="col-sm-6">
                                <img src="{{ asset($order->uploadNID) }}" alt="" style="max-width:250px">
                            </div>
                        </div>
                    @endif

                    <div class="row mt-3">
                        <div class="col-sm-12">
                            <h6><strong>Payment: </strong></h6>
                        </div>
                        <div class="col-sm-6">
                            <h6><strong>Payment Method: </strong>{{ $order->payment_method }}</h6>
                            <h6><strong>Account Number: </strong>{{ $order->account_number }}</h6>
                            <h6><strong>Transaction Id: </strong>{{ $order->transactionId }}</h6>
                            <h6><strong>Amount: </strong>{{ $order->amount }}</h6>
                            <h6><strong>Payment Status: </strong>
                                @if ($order->payment_status == 0)
                                    <span class="badge rounded-pill text-bg-danger">No Payment</span>
                                @elseif ($order->payment_status == 1)
                                    <span class="badge rounded-pill text-bg-info">Pending</span>
                                @elseif ($order->payment_status == 2)
                                    <span class="badge rounded-pill text-bg-success">Complete</span>
                                @elseif ($order->payment_status == 3)
                                    <span class="badge rounded-pill text-bg-danger"> Incomplete</span>
                                @else
                                    <span class="badge rounded-pill text-bg-danger">Failed</span>
                                @endif
                            </h6>
                        </div>
                        <div class="col-sm-6">
                            <img src="{{ asset($order->transaction_image) }}" alt="" style="max-width:250px">
                        </div>
                    </div>
                </div>
                <div class="mx-5 d-flex justify-content-end">
                    <a href="{{ route('company.order.edit', $order->slug) }}" class="btn btn-primary m-1">Update</a>
                    <button class="btn btn-success m-1" onclick="printDiv('printArea')">Print</button>
                    <a href="{{ url()->previous() }}" class="btn btn-info m-1">Back</a>
                </div>
            </div>
        </div>
    </div>
@endsection
