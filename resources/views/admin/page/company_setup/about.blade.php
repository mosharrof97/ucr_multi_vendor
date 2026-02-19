@extends('admin.partial.layout')
@section('title')
    About Us
@endsection
@section('content')
    <div class="container">
        <div class="row">

            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class="card-title">About form</h4>
                    </div>
                    <div class="card-body">
                        @include('components.message')
                        <form action="{{ route('admin.about') }}" id="form" method="post"
                            enctype="multipart/form-data">
                            @csrf
                            @if ($about)
                                @method('PUT')
                            @endif
                            <input type="hidden" name="about_id" value="{{ $about ? $about->id : '' }}">
                            <div class="row  p-3 align-items-end">

                                <style>
                                    #meta_title_Count,
                                    #charCount {
                                        font-weight: bold;
                                        color: green;
                                    }

                                    .exceeded {
                                        color: red;
                                    }
                                </style>
                                <div class="col-md-12 form-group">
                                    <label for="title">About<span class="text-danger">*</span></label>
                                    <input type="text" name="title" id="title" class="form-control" placeholder="Enter about title" value="{{ $about ? $about->title : '' }}">
                                    @error('title')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>

                                <div class="col-md-12 form-group">
                                    <label for="meta_title">About<span class="text-danger">*</span></label>
                                    <textarea name="meta_title" class="form-control" id="meta_title" cols="30" rows="10">{{ $about ? $about->meta_title : '' }}</textarea>
                                    <div>
                                        <span id="meta_title_Count">0</span>/400 characters
                                    </div>
                                    @error('meta_title')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>

                                <div class="col-md-12 form-group">
                                    <label for="desc">About<span class="text-danger">*</span></label>
                                    <textarea name="desc" class="form-control" id="desc" cols="30" rows="10">{{ $about ? $about->desc : '' }}</textarea>
                                    <div>
                                        <span id="charCount">0</span>/3000 characters
                                    </div>
                                    @error('desc')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>

                                
                                <div class="col-md-12 form-group">
                                    <label for="image">Image<span class="text-danger">*</span></label>
                                    <input type="file" id="image" name="image" class="form-control mb-2">

                                    @error('image')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror

                                    <div style="width: 8rem" class=" mb-1">
                                        <div id="" style="">
                                            <img style="width: 100%;" id="image_preview"
                                                src="{{ asset( $about ? $about->image : 'assets/img/placeholder.png') }}" alt="Preview image">
                                        </div>
                                    </div>
                                </div>

                                <div class="col-md-12 form-group">
                                    <input type="submit" id="submit" class="btn btn-primary" value="Submit">
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    {{-- <script src="{{ asset('assets/js/core/jquery-3.7.1.min.js') }}"></script> --}}
    {{-- <script>
    // Image 1
    $(document).ready(function() {
        $('#image').on('change', function() {
            var file = this.files[0];
            if (file) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    $('#image-preview').attr('src', e.target.result).show();
                };
                reader.readAsDataURL(file);
            } else {
                $('#image-preview').hide();
            }
        });
    });

</script> --}}

    {{-- CK Editor start --}}
    <script>
        $(document).ready(function() {
            const maxLength = 3000;

            ClassicEditor.create(document.querySelector('#desc'), {
                    toolbar: [
                        'heading', 'undo', 'redo', 'bold', 'italic', 'underline', 'strikethrough', 'code',
                        'superscript', 'subscript', 'fontColor', 'fontBackgroundColor', 'alignment',
                        'blockQuote', 'numberedList', 'bulletedList', 'link', 'imageUpload', 'mediaEmbed',
                        'insertTable', 'codeBlock', 'insertHorizontalRule', 'specialCharacters', 'emoji',
                        'customButton',
                    ]
                })
                .then(editor => {
                    const initialCharCount = editor.getData().replace(/<[^>]*>/g, '').length;
                    $('#charCount').text(initialCharCount);

                    editor.model.document.on('change:data', function() {
                        const charCount = editor.getData().replace(/<[^>]*>/g, '').length;
                        $('#charCount').text(charCount);

                        console.log(charCount);


                        if (charCount > maxLength) {
                            let content = editor.getData().replace(/<[^>]*>/g, '').substring(0,
                                maxLength);
                            editor.setData(content);
                            $('#charCount').text(maxLength);
                        }

                        if (charCount > maxLength) {
                            $('#charCount').addClass('exceeded');
                        } else {
                            $('#charCount').removeClass('exceeded');
                        }
                    });
                })
                .catch(error => {
                    console.error(error);
                });
        });
    </script>

    <script>
    $(document).ready(function() {
        const maxLength = 400;

        ClassicEditor.create(document.querySelector('#meta_title'), {
                toolbar: [
                    'heading'
                    , 'bold'
                    , 'italic'
                    , 'underline'
                    , 'strikethrough'
                    , 'superscript'
                    , 'subscript'
                    , 'fontColor'
                    , 'fontBackgroundColor'
                    , 'alignment'
                    , 'blockQuote'
                    , 'link'
                , ]
            })
            .then(editor => {
                const initialMetaTitleCount = editor.getData().replace(/<[^>]*>/g, '').length;
                $('#meta_title_Count').text(initialMetaTitleCount);

                editor.model.document.on('change:data', function() {
                    const meta_title_Count = editor.getData().replace(/<[^>]*>/g, '').length;
                    $('#meta_title_Count').text(meta_title_Count);

                    console.log(meta_title_Count);

                    if (meta_title_Count > maxLength) {
                        let content = editor.getData().replace(/<[^>]*>/g, '').substring(0, maxLength);
                        editor.setData(content);
                        // editor.execute('undo'); 
                        $('#meta_title_Count').text(maxLength);
                    }

                    if (meta_title_Count > maxLength) {
                        $('#meta_title_Count').addClass('exceeded');
                    } else {
                        $('#meta_title_Count').removeClass('exceeded');
                    }
                });
            })
            .catch(error => {
                console.error(error);
            });
    });

</script>
    {{-- CK Editor end --}}

    {{-- Image --}}
    <script>
        $(document).ready(function() {
            $("#image").change(function() {
                const file = this.files[0];
                // if (this.files[0].size > 500000) {

                //     Swal.fire(
                //         'Warning', 'Please upload jpeg,png,jpg or webp image less than 500kb!',
                //         'Warning'
                //     );
                //     $(this).val('');
                //     return false;
                // }
                var val = $(this).val();
                var validfile = 0;
                switch (val.substring(val.lastIndexOf('.') + 1).toLowerCase()) {
                    case 'jpg':
                    case 'jpeg':
                    case 'png':
                    case 'webp':
                        validfile = 1;
                        break;
                    default:
                        validfile = 2;
                        break;
                }
                if (validfile == 2) {
                    Swal.fire(
                        'Warning', 'Please upload jpeg,png,jpg or webp image format!', 'Warning'
                    );
                    $(this).val('');
                    return false;
                }
                if (file && validfile != 0 && validfile != 2) {
                    let reader = new FileReader();
                    reader.onload = function(event) {
                        $("#image_preview")
                            .attr("src", event.target.result);
                    };
                    reader.readAsDataURL(file);
                }
            });
        })
    </script>
    {{-- Image --}}

    <script>
        $(document).ready(function() {
            $('#submit').on('click', function() {
                $('#submit').props('disabled', true);
            })
        })
    </script>
@endsection
