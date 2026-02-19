@extends('admin.partial.layout')
@section('content')
    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header">
                    <h4 class="card-title">Page Bannar</h4>
                </div>
                <div class="card-body">
                    <form action="{{ route('admin.banner.store') }}" method="post" enctype="multipart/form-data">
                        @csrf
                        @if (!empty($banner) && $banner->id)
                            @method('PUT')
                        @endif
                        <input type="hidden" name="banner_id" value="{{ !empty($banner) ? $banner->id : '' }}">

                        <div class="row align-items-end">
                            <div class="col-md-6 form-group">
                                <label for="banner">Banner Image<span class="text-danger">*</span></label>
                                <span class="text-danger" style="font-size: 12px">(Image
                                    upload only JPG, JPEG, png, webp)</span>

                                <input type="file" class="form-control" id="banner" name="image" placeholder="">

                                @error('image')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>

                            <div class="col-md-6 form-group">
                                @if ($banner && $banner->image)
                                    <img id="banner-preview" src="{{ asset($banner->image) }}" alt="Slider Preview"
                                        class="w-50"
                                        style="max-height: 50px; border:2px solid rgb(199, 199, 199); padding:5px;" />
                                @else
                                    <img id="banner-preview" src="{{ asset('path/to/placeholder-image.jpg') }}"
                                        alt="No Image Available" class="w-50"
                                        style="max-height: 50px; border:2px solid rgb(199, 199, 199); padding:5px;" />
                                @endif
                            </div>

                            <div class="col-md-12 form-group text-end">
                                <input type="submit" class="btn btn-primary" value="Submit">
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <script>
        $(document).ready(function() {
            $('#banner').on('change', function() {
                var file = this.files[0];
                if (file) {
                    var reader = new FileReader();
                    reader.onload = function(e) {
                        $('#banner-preview').attr('src', e.target.result).show();
                    };
                    reader.readAsDataURL(file);
                } else {
                    $('#banner-preview').hide();
                }
            });
        });
    </script>
@endsection
