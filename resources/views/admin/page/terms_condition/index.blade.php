@extends('admin.partial.layout')
@section('title')
    Terms & Condition Us
@endsection
@section('content')
    <div class="container">
        <div class="row">

            <div class="col-md-12">
                <div class="card">
                    <div class="card-header">
                        <h4 class="card-title">Terms & Condition form</h4>
                    </div>
                    <div class="card-body">
                        @include('components.message')
                        <form action="{{ route('admin.terms_condition') }}" id="form" method="post"
                            enctype="multipart/form-data">
                            @csrf
                            @if ($termsCondition)
                                @method('PUT')
                            @endif
                            <input type="hidden" name="termsCondition_id"
                                value="{{ $termsCondition ? $termsCondition->id : '' }}">
                            <div class="row  p-3 align-items-end">
                                <div class="col-md-12 form-group">
                                    <label for="title">Terms & Condition Title</label>
                                    <input type="text" class="form-control" id="title" name="title" placeholder=""
                                        value="{{ $termsCondition ? $termsCondition->title : '' }}">

                                    @error('title')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>

                                <style>
                                    #sub_title_Count,
                                    #charCount {
                                        font-weight: bold;
                                        color: green;
                                    }

                                    .exceeded {
                                        color: red;
                                    }
                                </style>

                                <div class="col-md-12 form-group">
                                    <label for="desc">Terms & Condition Desc</label>
                                    <textarea name="desc" class="form-control" id="desc" cols="30" rows="10">{{ $termsCondition ? $termsCondition->desc : '' }}</textarea>
                                    <div>
                                        <span id="charCount">0</span>/2000 characters
                                    </div>
                                    @error('desc')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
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


    {{-- CK Editor start --}}
    <script>
        $(document).ready(function() {
            const maxLength = 2000;

            ClassicEditor.create(document.querySelector('#desc'), {
                    toolbar: [
                        'heading', 'undo', 'redo', 'bold', 'italic', 'underline', 'strikethrough', 'code',
                        'superscript', 'subscript', 'fontColor', 'fontBackgroundColor', 'alignment',
                        'blockQuote', 'numberedList', 'bulletedList', 'link',
                        // 'imageUpload', 
                        // 'mediaEmbed',   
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
    {{-- CK Editor start --}}

    <script>
        $(document).ready(function() {
            $('#submit').on('click', function() {
                $('#submit').props('disabled', true);
            })
        })
    </script>
@endsection
