@extends('admin.partial.layout')
@section('content')
    <style>
        .is-valid {
            border-color: #28a745;
        }

        .is-invalid {
            border-color: #dc3545;
        }

        .toggle-password {
            position: absolute;
            right: 20px;
            top: 44px;
            cursor: pointer;
            color: #777;
        }
    </style>
    <div class="row">
        <div class="col-md-12">
            <div class="card">
                <div class="card-header d-flex justify-content-between">
                    <div class="card-title">New company create</div>
                </div>
                <div class="card-body">
                    <form action="{{ route('admin.company.store') }}" method="post" enctype="multipart/form-data">
                        @csrf

                        <div class="row">
                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="name">Company Name</label>
                                    <input type="text" class="form-control" id="name" name="name"
                                        value="{{ old('name') }}" placeholder="Enter Company Name" />
                                    @error('name')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="username">Username</label> <span class="text-danger">*</span>
                                    <input type="text" class="form-control" id="username" name="username"
                                        value="{{ old('username') }}" placeholder="Enter Company Name" />
                                    @error('username')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="phone">Phone</label>
                                    <input type="phone" class="form-control" id="phone" name="phone"
                                        value="{{ old('phone') }}" placeholder="Enter phone....." />
                                    @error('phone')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="email">Email</label>
                                    <input type="email" class="form-control" id="email" name="email"
                                        value="{{ old('email') }}" placeholder="Enter Email" />
                                    @error('email')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6 col-lg-4">
                                <div class="form-group">
                                    <label for="address">Address</label>
                                    <input type="text" class="form-control" id="address" name="address"
                                        value="{{ old('address') }}" placeholder="Enter address" />
                                    @error('address')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <!-- Password -->
                            <div class="col-md-6">
                                <div class="form-group mb-3 position-relative">
                                    <label>Password <span class="text-danger">*</span></label>
                                    <input type="password" name="password" id="password" class="form-control"
                                        placeholder="******"
                                        title="Minimum 8 characters, uppercase, lowercase, numbers & symbols required">
                                    <span class="toggle-password" toggle="#password">
                                        <i class="fa fa-eye"></i>
                                    </span>
                                    @error('password')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <!-- Confirm Password -->
                            <div class="col-md-6">
                                <div class="form-group mb-3 position-relative">
                                    <label>Confirm Password <span class="text-danger">*</span></label>
                                    <input type="password" name="password_confirmation" id="password_confirmation"
                                        class="form-control" placeholder="******">
                                    <span class="toggle-password" toggle="#password_confirmation">
                                        <i class="fa fa-eye"></i>
                                    </span>
                                    @error('password_confirmation')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>
                        </div>
                        <div class="row">

                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="logo">Logo</label>
                                    <span class="text-danger" style="font-size: 11px">(Dimensions min: 200×200, Formats:
                                        JPG, PNG, JPEG, Max Size: 2000KB)</span>
                                    <input type="file" class="form-control" name="logo" id="logo" />

                                    @error('logo')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                                <div class="form-group">
                                    <img id="logo-preview" src="" alt="Logo Preview"
                                        style=" max-width: 100px; max-height: 100px; border:2px solid rgb(199, 199, 199); padding:5px;" />
                                </div>

                            </div>

                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="favicon">Favicon</label>
                                    <span class="text-danger" style="font-size: 11px">(Dimensions: 64×64, Formats: JPG,
                                        PNG, JPEG, Max Size: 100KB)</span>
                                    <input type="file" class="form-control" name="favicon" id="favicon" />

                                    @error('favicon')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                                <div class="form-group">
                                    <img id="favicon-preview" src="" alt="favicon Preview"
                                        style=" max-width: 100px; max-height: 100px; border:2px solid rgb(199, 199, 199); padding:5px;" />
                                </div>
                            </div>



                            <div class="col-md-12 col-lg-12">
                                <div class="form-group">
                                    <label for="info">Company Information</label>
                                    <textarea class="form-control" id="info" name="info" rows="5"></textarea>
                                    @error('info')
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

            <!-- JS -->
            <script>
                $(document).ready(function() {

                    // Confirm Password Check
                    function addConfirmationCheck(originalSelector, confirmSelector, fieldName) {
                        $(confirmSelector).on('blur', function() {
                            const originalVal = $(originalSelector).val();
                            const confirmVal = $(confirmSelector).val();

                            if (originalVal !== confirmVal) {
                                Swal.fire('Warning', fieldName + ' does not match!', 'warning');
                                $(confirmSelector).addClass('is-invalid').removeClass('is-valid').val('');
                            } else {
                                $(confirmSelector).removeClass('is-invalid').addClass('is-valid');
                            }
                        });
                    }

                    addConfirmationCheck('#password', '#password_confirmation', 'Password');


                    // FIXED: Remove validation classes when typing
                    $('input').on('input', function() {
                        $(this).removeClass('is-valid is-invalid');
                    });

                    // Password show/hide toggle
                    $(document).on('click', '.toggle-password', function() {
                        const input = $($(this).attr('toggle'));
                        const icon = $(this).find('i');

                        if (input.attr('type') === 'password') {
                            input.attr('type', 'text');
                            icon.removeClass('fa-eye').addClass('fa-eye-slash');
                        } else {
                            input.attr('type', 'password');
                            icon.removeClass('fa-eye-slash').addClass('fa-eye');
                        }
                    });
                });
            </script>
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
