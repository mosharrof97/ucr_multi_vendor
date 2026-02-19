@extends('company.partial.layout')
@section('content')
    <div class="row">
        <div class="col-md-12">
            <div class="container-fluid" style="background-color: #fffffff5;">
                <div class="page-inner">
                    <div class="d-flex align-items-left align-items-md-center flex-column flex-md-row pt-2 pb-4">
                        <div class="form-group" style="max-width:300px; min-width:200px;">
                            <form action="" method="get">
                                <select name="" id="" class="form-control" max-width="200">
                                    <option value="">All Data</option>
                                    <option value="">1 Day</option>
                                    <option value="">7 Day</option>
                                    <option value="">1 Month</option>
                                    <option value="">3 Month</option>
                                    <option value="">6 Month</option>
                                    <option value="">1 year</option>
                                    <option value="">3 year</option>
                                </select>
                            </form>
                        </div>
                    </div>
                    <div class="row ">
                        <div class="col-12 col-sm-6 col-md-6 col-xl-3">
                            <div class="card shadow">
                                <div class="card-body p-3">
                                    <div class="text-center">
                                        <h2 class="text-primary fw-bold m-0">0</h2>
                                        <h3 class="fw-bold m-0">Total Client</h3>
                                    </div>
                                    {{-- <div class="progress progress-sm">
                                        <div class="progress-bar bg-info w-75" role="progressbar" aria-valuenow="75"
                                            aria-valuemin="0" aria-valuemax="100"></div>
                                    </div>
                                    <div class="d-flex justify-content-between mt-2">
                                        <p class="text-muted mb-0">Change</p>
                                        <p class="text-muted mb-0">75%</p>
                                    </div> --}}
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-sm-6 col-md-6 col-xl-3">
                            <div class="card shadow">
                                <div class="card-body p-3">
                                    <div class="text-center">
                                        <h2 class="text-primary fw-bold m-0"><b>0</b></h2>
                                        <h3 class="fw-bold m-0">Total Value</h3>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-sm-6 col-md-6 col-xl-3">
                            <div class="card shadow">
                                <div class="card-body p-3">
                                    <div class="text-center">
                                        <h2 class="text-primary fw-bold m-0"><b>0</b></h2>
                                        <h3 class="fw-bold m-0">Total Value</h3>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-12 col-sm-6 col-md-6 col-xl-3">
                            <div class="card shadow">
                                <div class="card-body p-3">
                                    <div class="text-center">
                                        <h2 class="text-primary fw-bold m-0"><b>0</b></h2>
                                        <h3 class="fw-bold m-0">Total Value</h3>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection
