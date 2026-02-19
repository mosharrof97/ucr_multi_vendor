@extends('admin.partial.layout')
@section('title')
    Page title
@endsection
@section('content')
    <div class="row">
        <div class="col-md-12">
            <div class="">
                @include('components.message')
            </div>
            <div class="row">
                {{-- Home card --}}

                <div class="col-md-12">
                    <h4 class="p-2 my-2" style="background-color: #3ac9d7 !important;">Home Card Section</h4>
                </div>
                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header">
                            <h4 class="card-title">Event title</h4>
                        </div>
                        <div class="card-body p-1">
                            <form action="{{ route('admin.page_title_desc') }}" method="post">
                                @csrf
                                <input type="hidden" name="type" value="event_title_desc">
                                <div class="form-group">
                                    <label for="title">Title</label>
                                    <input type="text" class="form-control" name="title" id="title"
                                        value="{{ adminSetting('event_title_desc') !== null ? adminSetting('event_title_desc')->title : '' }}">
                                </div>
                                <div class="form-group">
                                    <label for="desc">Description</label>
                                    <textarea class="form-control" name="desc" id="desc" cols="" rows="2">{{ adminSetting('event_title_desc') !== null ? adminSetting('event_title_desc')->desc : '' }}</textarea>
                                </div>
                                <div class="form-group">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </form>
                        </div>
                    </div>
                </div>


                {{-- Page title --}}
                <div class="col-md-12">
                    <h4 class="p-2 my-2" style="background-color: #3ac9d7 !important;">Page Title</h4>
                </div>

                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header">
                            <h4 class="card-title">Blog Page</h4>
                        </div>
                        <div class="card-body p-1">
                            <form action="{{ route('company.page_title_desc') }}" method="post">
                                @csrf
                                <input type="hidden" name="type" value="blog_title_desc">
                                <div class="form-group">
                                    <label for="title">Title</label>
                                    <input type="text" class="form-control" name="title" id="title"
                                        value="{{ adminSetting('blog_title_desc') !== null ? adminSetting('blog_title_desc')->title : '' }}">
                                </div>

                                <div class="form-group">
                                    <label for="desc">Description</label>
                                    <textarea class="form-control" name="desc" id="desc" cols="" rows="2">{{ adminSetting('blog_title_desc') !== null ? adminSetting('blog_title_desc')->desc : '' }}</textarea>
                                </div>
                                <div class="form-group">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header">
                            <h4 class="card-title">About Page</h4>
                        </div>
                        <div class="card-body p-1">
                            <form action="{{ route('company.page_title_desc') }}" method="post">
                                @csrf
                                <input type="hidden" name="type" value="about_title_desc">
                                <div class="form-group">
                                    <label for="title">Title</label>
                                    <input type="text" class="form-control" name="title" id="title"
                                        value="{{ adminSetting('about_title_desc') !== null ? adminSetting('about_title_desc')->title : '' }}">
                                </div>

                                <div class="form-group">
                                    <label for="desc">Description</label>
                                    <textarea class="form-control" name="desc" id="desc" cols="" rows="2">{{ adminSetting('about_title_desc') !== null ? adminSetting('about_title_desc')->desc : '' }}</textarea>
                                </div>
                                <div class="form-group">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </form>
                        </div>
                    </div>
                </div>


                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header">
                            <h4 class="card-title">Our Team</h4>
                        </div>
                        <div class="card-body p-1">
                            <form action="{{ route('company.page_title_desc') }}" method="post">
                                @csrf
                                <input type="hidden" name="type" value="partner_title_desc">
                                <div class="form-group">
                                    <label for="title">Title</label>
                                    <input type="text" class="form-control" name="title" id="title"
                                        value="{{ adminSetting('partner_title_desc') !== null ? adminSetting('partner_title_desc')->title : '' }}">
                                </div>
                                <div class="form-group">
                                    <label for="desc">Description</label>
                                    <textarea class="form-control" name="desc" id="desc" cols="" rows="2">{{ adminSetting('partner_title_desc') !== null ? adminSetting('partner_title_desc')->desc : '' }}</textarea>
                                </div>
                                <div class="form-group">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </form>
                        </div>
                    </div>
                </div>


                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header">
                            <h4 class="card-title">Service Page</h4>
                        </div>
                        <div class="card-body p-1">
                            <form action="{{ route('company.page_title_desc') }}" method="post">
                                @csrf
                                <input type="hidden" name="type" value="service_title_desc">
                                <div class="form-group">
                                    <label for="title">Title</label>
                                    <input type="text" class="form-control" name="title" id="title"
                                        value="{{ adminSetting('service_title_desc') !== null ? adminSetting('service_title_desc')->title : '' }}">
                                </div>
                                <div class="form-group">
                                    <label for="desc">Description</label>
                                    <textarea class="form-control" name="desc" id="desc" cols="" rows="2">{{ adminSetting('service_title_desc') !== null ? adminSetting('service_title_desc')->desc : '' }}</textarea>
                                </div>
                                <div class="form-group">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </form>
                        </div>
                    </div>
                </div>

                <div class="col-md-4">
                    <div class="card">
                        <div class="card-header">
                            <h4 class="card-title">Contact Page</h4>
                        </div>
                        <div class="card-body p-1">
                            <form action="{{ route('company.page_title_desc') }}" method="post">
                                @csrf
                                <input type="hidden" name="type" value="contact_title_desc">
                                <div class="form-group">
                                    <label for="title">Title</label>
                                    <input type="text" class="form-control" name="title" id="title"
                                        value="{{ adminSetting('contact_title_desc') !== null ? adminSetting('contact_title_desc')->title : '' }}">
                                </div>
                                <div class="form-group">
                                    <label for="sub_title">Sub title</label>
                                    <input type="text" class="form-control" name="sub_title" id="sub_title"
                                        value="{{ adminSetting('contact_title_desc') !== null ? adminSetting('contact_title_desc')->sub_title : '' }}">
                                </div>
                                <div class="form-group">
                                    <label for="desc">Description</label>
                                    <textarea class="form-control" name="desc" id="desc" cols="" rows="2">{{ adminSetting('contact_title_desc') !== null ? adminSetting('contact_title_desc')->desc : '' }}</textarea>
                                </div>
                                <div class="form-group">
                                    <input type="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </form>
                        </div>
                    </div>
                </div>


            </div>
        </div>
    </div>
@endsection
