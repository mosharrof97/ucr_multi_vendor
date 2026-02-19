@extends('admin.partial.layout')
@section('title')
    Page title
@endsection
@section('content')
    <div class="container">
        <div class="">
            @include('components.message')
        </div>

        <div class="card">
            <div class="card-body">
                <div class="row">
                    @error('url')
                        <div class="">
                            <span class="text-danger">{{ $message }}</span>
                        </div>
                    @enderror
                    <div class="col-md-12 mb-4">
                        <form action="{{ route('admin.social_media') }}" method="post">
                            @csrf
                            <input type="hidden" name="name" value="facebook">
                            <div class="row g-3 align-items-center">
                                <div class="col-lg-2 col-sm-3">
                                    <label for="facebook" class="col-form-label">Facebook</label>
                                </div>
                                <div class="col-lg-10 col-sm-9">
                                    <input type="text" name="url" id="facebook" class="form-control"
                                        value="{{ socialMedia('facebook') ? socialMedia('facebook')->url : '' }}" required>
                                </div>

                                <div class="col-lg-12 text-end">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </div>
                        </form>
                    </div>

                    <div class="col-md-12 mb-4">
                        <form action="{{ route('admin.social_media') }}" method="post">
                            @csrf
                            <input type="hidden" name="name" value="linkedin">
                            <div class="row g-3 align-items-center">
                                <div class="col-lg-2 col-sm-3">
                                    <label for="linkedin" class="col-form-label">Linkedin</label>
                                </div>
                                <div class="col-lg-10 col-sm-9">
                                    <input type="text" name="url" id="linkedin" class="form-control"
                                        value="{{ socialMedia('linkedin') ? socialMedia('linkedin')->url : '' }}" required>
                                </div>

                                <div class=" col-lg-12 text-end">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </div>
                        </form>
                    </div>

                    <div class="col-md-12 mb-4">
                        <form action="{{ route('admin.social_media') }}" method="post">
                            @csrf
                            <input type="hidden" name="name" value="twitter">
                            <div class="row g-3 align-items-center">
                                <div class="col-lg-2 col-sm-3">
                                    <label for="twitter" class="col-form-label">Twitter</label>
                                </div>
                                <div class="col-lg-10 col-sm-9">
                                    <input type="text" name="url" id="twitter" class="form-control"
                                        value="{{ socialMedia('twitter') ? socialMedia('twitter')->url : '' }}" required>
                                </div>

                                <div class=" col-lg-12 text-end">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </div>
                        </form>
                    </div>

                    <div class="col-md-12 mb-4">
                        <form action="{{ route('admin.social_media') }}" method="post">
                            @csrf
                            <input type="hidden" name="name" value="youtube">
                            <div class="row g-3 align-items-center">
                                <div class="col-lg-2 col-sm-3">
                                    <label for="youtube" class="col-form-label">Youtube</label>
                                </div>
                                <div class="col-lg-10 col-sm-9">
                                    <input type="text" name="url" id="youtube" class="form-control"
                                        value="{{ socialMedia('youtube') ? socialMedia('youtube')->url : '' }}" required>
                                </div>

                                <div class="col-lg-12 text-end">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
@endsection
