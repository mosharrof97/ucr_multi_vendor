@extends('admin.partial.layout')
@section('content')
    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between">
                    <div class="card-title">Company New Info </div>

                    {{-- <a href="{{ route('Company_info.bannar') }}" class="btn btn-primary">Bannar</a> --}}
                </div>
                <div class="card-body">
                    <form action="{{ route('admin.company_info.store') }}" method="post" enctype="multipart/form-data">
                        @csrf
                        @if ($info)
                            @method('put')
                        @endif

                        <div class="row">
                            <div class="col-md-6 col-lg-4">
                                <input type="hidden" class="form-control" id="id" name="id"
                                    value="{{ !empty($info) ? $info->id : '' }}" />
                                <div class="form-group">
                                    <label for="company_name">Company Name</label>
                                    <input type="text" class="form-control" id="company_name" name="name"
                                        value="{{ !empty($info) ? $info->name : '' }}" placeholder="Enter Company Name" />
                                    @error('name')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="slogan">Slogan</label> <span class="text-danger">(Maximum 100
                                        characters)</span>
                                    <input type="text" class="form-control" id="slogan" name="slogan"
                                        value="{{ !empty($info) ? $info->slogan : '' }}" placeholder="Enter Company Name" />
                                    @error('slogan')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="phone">Phone</label>
                                    <input type="phone" class="form-control" id="phone" name="phone"
                                        value="{{ !empty($info) ? $info->phone : '' }}" placeholder="Enter phone....." />
                                    @error('phone')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="email">Email</label>
                                    <input type="email" class="form-control" id="email" name="email"
                                        value="{{ !empty($info) ? $info->email : '' }}" placeholder="Enter Email" />
                                    @error('email')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="address">Address</label>
                                    <input type="text" class="form-control" id="address" name="address"
                                        value="{{ !empty($info) ? $info->address : '' }}" placeholder="Enter address" />
                                    @error('address')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            {{-- <div class="col-md-6 col-lg-4">
                            <div class="form-group">
                                <label for="thana">Thana</label>
                                <select name="thana" id="thana" class="form-control">
                                    <option value="">Select thana</option>
                                    @foreach ($thana as $key => $data)
                                    <option value="{{ $data->name }}" {{ !empty($info->thana) && $data->name == $info->thana ? 'selected' : '' }}>
                                        {{ $data->name }}</option>
                                    @endforeach
                                </select>
                                @error('thana')
                                <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <div class="form-group">
                                <label for="district">District</label>
                                <select name="district" id="district" name="district" class="form-control">
                                    <option value="">Select district</option>
                                    @foreach ($districts as $key => $data)
                                    <option value="{{ $data->name }}" {{ !empty($info->district) && $data->name == $info->district ? 'selected' : '' }}>
                                        {{ $data->name }}</option>
                                    @endforeach
                                </select>
                                @error('district')
                                <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div> --}}

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="map">Location Map</label>
                                    <input type="url" class="form-control" name="map" id="map" maxlength="255"
                                        placeholder="Enter map URL" value="{{ !empty($info) ? $info->map : '' }}" />

                                    @error('map')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="logo">Logo</label>
                                    <span class="text-danger" style="font-size: 11px">(Dimensions min: 200×200, Formats:
                                        JPG, PNG, JPEG, Max Size: 2000KB)</span>
                                    <input type="file" class="form-control" name="logo" id="logo" />
                                    <input type="hidden" class="form-control" name="old_logo" id="old_logo"
                                        value="{{ !empty($info) ? $info->logo : '' }}" />
                                    @error('logo')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                                <div class="form-group">
                                    <img id="logo-preview" src="{{ !empty($info) ? getAdminLogo() : '' }}"
                                        alt="Logo Preview"
                                        style=" max-width: 100px; max-height: 100px; border:2px solid rgb(199, 199, 199); padding:5px;" />
                                </div>

                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="favicon">Favicon</label>
                                    <span class="text-danger" style="font-size: 11px">(Dimensions: 64×64, Formats: JPG,
                                        PNG, JPEG, Max Size: 100KB)</span>
                                    <input type="file" class="form-control" name="favicon" id="favicon" />
                                    <input type="hidden" class="form-control" name="old_favicon" id="old_favicon"
                                        value="{{ !empty($info) ? $info->favicon : '' }}" />
                                    @error('favicon')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                                <div class="form-group">
                                    <img id="favicon-preview" src="{{ !empty($info) ? asset($info->favicon) : '' }}"
                                        alt="favicon Preview"
                                        style=" max-width: 100px; max-height: 100px; border:2px solid rgb(199, 199, 199); padding:5px;" />
                                </div>
                            </div>



                            <div class="col-md-12 col-lg-12">
                                <div class="form-group">
                                    <label for="company_info">Company Info</label>
                                    <textarea class="form-control" id="company_info" name="company_info" rows="5">{{ !empty($info) ? $info->info : '' }}</textarea>
                                    @error('company_info')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-12">
                                <div class="form-group">
                                    <input type="Submit" class="btn btn-success" value="submit">
                                </div>
                            </div>
                        </div>
                    </form>
                </div>

            </div>

            {{-- --}}
            <div class="card">
                <div class="card-header d-flex justify-content-between">
                    <div class="card-title">Company Info</div>
                </div>
                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table">
                            <thead>
                                <th>Name</th>
                                <th>Phone</th>
                                <th>Email</th>
                                <th>Address</th>
                                <th>City</th>
                                <th>Distict</th>
                                <th>Logo</th>
                                <th>Action</th>
                            </thead>
                            <tbody>
                                @if (!empty($info))
                                    <tr>
                                        <td>{{ $info->name }}</td>
                                        <td>{{ $info->phone }}</td>
                                        <td>{{ $info->email }}</td>
                                        <td>{{ $info->address }}</td>
                                        <td>{{ $info->thana }}</td>
                                        <td>{{ $info->district }}</td>
                                        <td><img src="{{ asset($info->logo) }}" alt="No Image"
                                                style=" max-width: 70px; max-height: 70px; border:2px solid rgb(199, 199, 199); padding:5px;">
                                        </td>
                                        <td>
                                            <a href="#" class="btn btn-primary">Edit</a>
                                        </td>
                                    </tr>
                                @else
                                    <tr>
                                        <td colspan="8">
                                            <h4 class="text-center text-danger">No data</h4>
                                        </td>
                                    </tr>
                                @endif

                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            {{-- Bennar --}}
            {{-- <div class="card">
                <div class="card-header d-flex justify-content-between">
                    <div class="card-title">Banner</div>
                </div>
                <div class="card-body">
                </div>
            </div> --}}
        </div>
    </div>

    <script src="{{ asset('assets/js/core/jquery-3.7.1.min.js') }}"></script>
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

    <script>
        $(document).ready(function() {
            function validateImage(input, previewId, maxSize, requiredWidth = null, requiredHeight = null) {
                var file = input.files[0];

                if (file) {
                    // File size validation
                    if (file.size > maxSize) {
                        Swal.fire({
                            icon: 'warning',
                            title: 'File Too Large',
                            text: `Please upload a JPG, PNG, or JPEG image less than ${maxSize / 1000} KB!`,
                        });
                        $(input).val('');
                        $(previewId).hide();
                        return false;
                    }

                    // File extension validation
                    var fileExt = file.name.split('.').pop().toLowerCase();
                    var validExtensions = ['jpg', 'jpeg', 'png'];

                    if (!validExtensions.includes(fileExt)) {
                        Swal.fire({
                            icon: 'warning',
                            title: 'Invalid Format',
                            text: 'Please upload an image in JPG, JPEG, or PNG format!',
                        });
                        $(input).val('');
                        $(previewId).hide();
                        return false;
                    }

                    // Validate Image Dimensions
                    var reader = new FileReader();
                    reader.onload = function(e) {
                        var img = new Image();
                        img.src = e.target.result;
                        img.onload = function() {
                            if ((requiredWidth && this.width !== requiredWidth) || (requiredHeight && this
                                    .height !== requiredHeight)) {
                                Swal.fire({
                                    icon: 'warning',
                                    title: 'Invalid Image Dimensions',
                                    text: `Image must be exactly ${requiredWidth}×${requiredHeight} pixels!`,
                                });
                                $(input).val('');
                                $(previewId).hide();
                                return false;
                            }
                            $(previewId).attr('src', e.target.result).css('display', 'block');
                        };
                    };
                    reader.readAsDataURL(file);
                } else {
                    $(previewId).hide();
                }
            }

            $('#favicon').on('change', function() {
                validateImage(this, '#favicon-preview', 100000, 64, 64); // Max 100KB, 64×64 px
            });

            $('#logo').on('change', function() {
                // validateImage(this, '#logo-preview', 2000000, 200); // Max 2MB, 200px width
                validateImage(this, '#logo-preview', 2000000); // Max 2MB, 200px width
            });
        });
    </script>

    <script>
        $(document).ready(function() {

            function fetchThana(districtSelector, thanaSelector) {
                $(districtSelector).on('change', function() {
                    let district = $(this).val();

                    $.ajax({
                        type: 'GET',
                        url: "{{ route('thana') }}",
                        data: {
                            // _token: "{{ csrf_token() }}",
                            district: district
                        },
                        success: function(response) {

                            let thanaList = response['thana'];
                            let $thanaDropdown = $(thanaSelector);

                            $thanaDropdown.find("option:not(:first)").remove();

                            $.each(thanaList, function(index, element) {
                                $thanaDropdown.append(
                                    `<option value="${element.name}">${element.name}</option>`
                                );
                            });
                        },
                        error: function(xhr, status, error) {
                            console.error('Error:', error);
                            alert('Failed to fetch thana. Please try again.');
                        }
                    });
                });
            }

            // Apply function for both present and permanent addresses
            fetchThana('#district', '#thana');
        });
    </script>
@endsection
