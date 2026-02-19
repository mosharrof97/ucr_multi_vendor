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
                        <img src="{{ getAdminLogo() }}" alt="navbar brand" class="navbar-brand mb-2" width="100" />
                        <h2 class="text-center bold">{{ getAdmin()->name }}</h2>
                        <h6 class="m-0 text-center"><b>Phone:</b> {{ getAdmin()->phone }}</h6>
                        <h6 class="m-0 text-center"><b>Email:</b> {{ getAdmin()->email }}</h6>
                    </div>
                    <div class="fw-bold text-primary">
                        <span>{{ $contact->created_at->format('h:m A  d-M-Y') }}</span>
                    </div>
                    <div class="text-start">
                        <h4>{{ $contact->name }}</h4>
                        <h6><strong> Phone: </strong>{{ $contact->phone }}</h6>
                        <h6><strong>Email: </strong>{{ $contact->email }}</h6>
                        <h6><strong>Category: </strong>{{ $contact->category }}</h6>
                        <h6><strong>Sub Category: </strong>{{ $contact->sub_category }}</h6>
                    </div>
                    <br>
                    <div class="">
                        <p> <b>Subject : </b>{{ $contact->subject }}</p>
                    </div>
                    <div class="">
                        <p> {{ $contact->message }}</p>
                    </div>
                </div>
                <div class="mx-5 d-flex justify-content-end">
                    <button class="btn btn-success m-1" onclick="printDiv('printArea')">Print</button>
                    <a href="{{ url()->previous() }}" class="btn btn-primary m-1">Back</a>
                </div>
            </div>
        </div>
    </div>
@endsection
