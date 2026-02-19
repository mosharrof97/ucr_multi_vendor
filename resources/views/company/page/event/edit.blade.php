@extends('company.partial.layout')

@section('title')
    event Post
@endsection
@section('content')
    <style>

    </style>

    <div class="page-body page-content">
        <div class="container-xl">
            <form action="{{ route('company.event.edit', $event->slug) }}" method="POST" enctype="multipart/form-data">
                @csrf
                @method('put')

                <input type="hidden" name="eventId" value="{{ $event->id }}">
                <div class="row">
                    <div class="gap-3 col-md-9">
                        <div class="card mb-2">
                            <div class="card-body">
                                <h4>Update Event</h4>
                            </div>
                        </div>
                        <div class="card mb-3">
                            <div class="card-body">
                                <div class="form-body">
                                    <div class="mb-3 position-relative">
                                        <label for="name" class="form-label required">Name</label>
                                        <input class="form-control" placeholder="event name..." name="name"
                                            type="text" id="name" value="{{ $event->name }}" required="required"
                                            aria-required="true">

                                        @error('name')
                                            <span class="text-danger">{{ $message }}</span>
                                        @enderror
                                    </div>


                                    <div class="mb-3 position-relative">
                                        <label for="date" class="form-label required">Date</label>
                                        <input type="date" class="form-control"
                                            name="date" id="date" value="{{ $event->date->format('Y-m-d') }}">

                                        @error('date')
                                            <span class="text-danger">{{ $message }}</span>
                                        @enderror
                                    </div>

                                    <div class="mb-3 position-relative">
                                        <label for="location" class="form-label required">Event location</label>
                                        <input type="text" class="form-control" value="{{ $event->location }}"
                                            name="location" id="location">

                                        @error('location')
                                            <span class="text-danger">{{ $message }}</span>
                                        @enderror
                                    </div>

                                    <div class="mb-3 position-relative">
                                        <table class="table">
                                            <thead>
                                                <tr>
                                                    <th>Category</th>
                                                    <th>Distance</th>
                                                    <th>Price</th>
                                                    <th>Discount</th>
                                                    <th></th>
                                                </tr>
                                            </thead>
                                            <tbody id="priceRows">
                                                @foreach($tickets as $i => $ticket)
                                                <tr>
                                                    <td>
                                                        <input type="hidden" name="prices[{{ $i }}][slug]" value="{{ $ticket->slug }}">
                                                        <select name="prices[{{ $i }}][category_id]" class="form-control">
                                                            @foreach($category as $cat)
                                                                <option value="{{ $cat->id }}"
                                                                    {{ $ticket->category_id == $cat->id ? 'selected' : '' }}>
                                                                    {{ $cat->name }}
                                                                </option>
                                                            @endforeach
                                                        </select>
                                                    </td>

                                                    <td>
                                                        <select name="prices[{{ $i }}][distance_id]" class="form-control">
                                                            @foreach($distances as $dis)
                                                                <option value="{{ $dis->id }}"
                                                                    {{ $ticket->distance_id == $dis->id ? 'selected' : '' }}>
                                                                    {{ $dis->title }}
                                                                </option>
                                                            @endforeach
                                                        </select>
                                                    </td>

                                                    <td>
                                                        <input type="number" name="prices[{{ $i }}][price]" class="form-control"
                                                            value="{{ $ticket->price }}">
                                                    </td>

                                                    <td>
                                                        <input type="number" name="prices[{{ $i }}][discount]" class="form-control"
                                                            value="{{ $ticket->discount }}">
                                                    </td>

                                                    <td>
                                                        <button type="button" class="btn btn-danger removeRow">✕</button>
                                                    </td>
                                                </tr>
                                                @endforeach
                                            </tbody>
                                        </table>

                                        <button type="button" id="addRow" class="btn btn-sm btn-primary">+ Add More</button>
                                    </div>

                                    <div class="mb-3 position-relative">
                                        <label for="desc" class="form-label required">Description</label>

                                        <textarea class="form-control" cols="10" rows="8" placeholder="Write your description" required="required"
                                            id="desc" name="desc" cols="50" aria-required="true" style="">{{ $event->desc }}</textarea>

                                        @error('desc')
                                            <span class="text-danger">{{ $message }}</span>
                                        @enderror
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3 gap-3 d-flex flex-column-reverse flex-md-column mb-md-0 mb-5">
                        <div class="card mb-2">
                            <div class="card-header">
                                <h4 class="card-title">
                                    Publish
                                </h4>
                            </div>
                            <div class="card-body">
                                <div class="btn-list">
                                    <button class="btn btn-primary" type="submit" value="apply" name="submitter">
                                        <i class="far fa-save me-1" style="font-size: 17px"></i>
                                        Save
                                    </button>
                                </div>
                            </div>
                        </div>

                        <div class="card mb-2">
                            <div class="card-header">
                                <h4 class="card-title">
                                    <label for="status" class="form-label required">Status</label>
                                </h4>
                            </div>
                            <div class=" card-body">
                                <select class="form-control form-select" required="required" id="status" name="status"
                                    aria-required="true">
                                    <option value="2" {{ $event->status == '2' ? 'selected' : '' }}>Published</option>
                                    <option value="1" {{ $event->status == '1' ? 'selected' : '' }}>Unpublished
                                    </option>
                                    <option value="0" {{ $event->status == '0' ? 'selected' : '' }}>Draft</option>
                                </select>

                                @error('status')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>

                        <div class="card mb-2">
                            <div class="card-header">
                                <h4 class="card-title">
                                    <label for="is_active" class="form-label required">Active Status</label>
                                </h4>
                            </div>
                            <div class=" card-body">
                                <select class="form-control form-select" required="required" id="is_active"
                                    name="is_active" aria-required="true">
                                    <option value="1" {{ $event->is_active == true ? 'selected' : '' }}>Active
                                    </option>
                                    <option value="0" {{ $event->is_active == false ? 'selected' : '' }}>In-Active
                                    </option>
                                </select>

                                @error('is_active')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>

                        <div class="card mb-2">
                            <div class="card-header">
                                <h4 class="card-title">
                                    <label for="image" class="form-label">Image</label>
                                </h4>
                            </div>
                            <div class=" card-body">
                                <div class="">
                                    <input type="file" id="image" name="image" class="form-control mb-2">
                                    <input type="hidden" name="old_image" value="{{ $event->image }}">

                                    @error('image')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror

                                    <div style="width: 8rem" class=" mb-1">
                                        <div id="" style="">
                                            <img style="width: 100%;" id="image_preview"
                                                src="{{ asset($event->image) }}" alt="Preview image">
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </form>
        </div>
    </div>

    {{-- Content --}}
    {{-- <script>
        $(document).ready(function() {
            const maxLength = 2000;
    
            ClassicEditor.create(document.querySelector('#content'), {
                toolbar: [
                    // 'heading',
                    'undo', 
                    'redo', 
                    // 'bold', 
                    // 'italic', 
                    // 'underline',
                    // 'strikethrough', 
                    // 'superscript', 
                    // 'subscript', 
                    // 'fontColor', 
                    // 'fontBackgroundColor', 
                    // 'alignment', 
                    // 'blockQuote', 
                    // 'link', 
                ]
            })
            .then(editor => {
                
            })
            .catch(error => {
                console.error(error); 
            });
        });
    </script> --}}
    {{-- Content End --}}
    {{-- Image --}}
    {{-- <script>
    $(document).ready(function() {
        $("#image").change(function() {
            const file = this.files[0];
            if (this.files[0].size > 100000) {

                Swal.fire(
                    'Warning', 'Please upload jpg or jpeg image less than 100kb!', 'Warning'
                );
                $(this).val('');
                return false;
            }
            var val = $(this).val();
            var validfile = 0;
            switch (val.substring(val.lastIndexOf('.') + 1).toLowerCase()) {
                case 'jpg':
                case 'jpeg':
                    validfile = 1;
                    break;
                default:
                    validfile = 2;
                    break;
            }
            if (validfile == 2) {
                Swal.fire(
                    'Warning', 'Please upload jpg or jpeg image format!', 'Warning'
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

</script> --}}

    {{-- add ticket --}}
    <script>
        let index = {{ count($tickets) }};

        $('#addRow').click(function () {
            $('#priceRows').append(`
                <tr>
                    <td>
                        <select name="prices[${index}][category_id]" class="form-control">
                            <option value="">Select</option>
                            @foreach($category as $cat)
                                <option value="{{ $cat->id }}">{{ $cat->name }}</option>
                            @endforeach
                        </select>
                    </td>
                    <td>
                        <select name="prices[${index}][distance_id]" class="form-control">
                            <option value="">Select</option>
                            @foreach($distances as $dis)
                                <option value="{{ $dis->id }}">{{ $dis->title }}</option>
                            @endforeach
                        </select>
                    </td>
                    <td><input type="number" name="prices[${index}][price]" placeholder="0.00" class="form-control"></td>
                    <td><input type="number" name="prices[${index}][discount]" placeholder="0.00" class="form-control"></td>
                    <td><button type="button" class="btn btn-danger removeRow">✕</button></td>
                </tr>
            `);
            index++;
        });

    </script>
    <script>
        $(document).on('click', '.removeRow', function () {
            $(this).closest('tr').remove();
        });
    </script>
     {{-- Add ticket end--}}


    <script>
        $(document).ready(function() {
            $("#image").change(function() {
                const file = this.files[0];
                if (this.files[0].size > 500000) {

                    Swal.fire(
                        'Warning', 'Please upload jpeg,png,jpg or webp image less than 500kb!',
                        'Warning'
                    );
                    $(this).val('');
                    return false;
                }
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
@endsection
