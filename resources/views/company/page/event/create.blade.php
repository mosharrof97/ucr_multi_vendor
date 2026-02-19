@extends('company.partial.layout')

@section('title')
    <span>Events</span>
@endsection
@section('content')
    <style>

    </style>

    <div class="page-body page-content">
        <div class="container-xl">
            <form action="{{ route('company.event.create') }}" method="POST" enctype="multipart/form-data">
                @csrf
                <div class="row">
                    <div class="gap-3 col-md-9">
                        <div class="card mb-2">
                            <div class="card-body">
                                <h4>Event</h4>
                            </div>
                        </div>
                        <div class="card mb-3">
                            <div class="card-body">
                                <div class="form-body">
                                    <div class="mb-3 position-relative">
                                        <label for="name" class="form-label required">Name</label>
                                        <input class="form-control" placeholder="event name..." required="required"
                                            name="name" type="text" id="name" aria-required="true">

                                        @error('name')
                                            <span class="text-danger">{{ $message }}</span>
                                        @enderror
                                    </div>


                                    <div class="mb-3 position-relative">
                                        <label for="date" class="form-label required">Event date</label>
                                        <input type="date" class="form-control" placeholder="Enter event date"
                                            name="date" id="date">

                                        @error('date')
                                            <span class="text-danger">{{ $message }}</span>
                                        @enderror
                                    </div>

                                    <div class="mb-3 position-relative">
                                        <label for="location" class="form-label required">Event location</label>
                                        <input type="text" class="form-control" placeholder="Enter event location"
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
                                                </tr>
                                            </thead>
                                            <tbody id="priceRows">
                                                <tr>
                                                    <td>
                                                        <select name="prices[0][category_id]" class="form-control">
                                                            <option value="">select</option>
                                                            @foreach ($category as $cat)
                                                                <option value="{{ $cat->id }}">{{ $cat->name }}
                                                                </option>
                                                            @endforeach
                                                        </select>
                                                    </td>
                                                    <td>
                                                        <select name="prices[0][distance_id]" class="form-control">
                                                            <option value="">select</option>
                                                            @foreach ($distances as $dis)
                                                                <option value="{{ $dis->id }}">{{ $dis->title }}
                                                                </option>
                                                            @endforeach
                                                        </select>
                                                    </td>
                                                    <td>
                                                        <input type="number" name="prices[0][price]" class="form-control">
                                                    </td>
                                                    <td>
                                                        <input type="number" name="prices[0][discount]"
                                                            class="form-control">
                                                    </td>
                                                </tr>
                                            </tbody>
                                        </table>

                                        <button type="button" id="addRow">+ Add More</button>

                                    </div>

                                    <div class="mb-3 position-relative">
                                        <label for="desc" class="form-label required">Description</label>

                                        <textarea class="form-control" cols="10" rows="8" placeholder="Write your description" required="required"
                                            id="desc" name="desc" cols="50" aria-required="true" style=""></textarea>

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
                                <h4 class="card-title">Publish</h4>
                            </div>
                            <div class="card-body">
                                <div class="btn-list">
                                    <button class="btn btn-primary" type="submit">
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
                                    <option value="2">Published</option>
                                    <option value="1">Pending</option>
                                    <option value="0">Draft</option>
                                </select>

                                @error('status')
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

                                    @error('image')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror

                                    <div style="width: 8rem" class=" mb-1">
                                        <div id="" style="">
                                            <img style="width: 100%;" id="image_preview"
                                                src="{{ asset('assets/img/placeholder.png') }}" alt="Preview image">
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

    {{-- Add Field --}}
    <script>
        let priceIndex = 1;

        $('#addRow').on('click', function() {
            $('#priceRows').append(`
            <tr>
                <td>
                    <select name="prices[${priceIndex}][category_id]" class="form-control" required>
                        <option value="">Select</option>
                        @foreach ($category as $cat)
                            <option value="{{ $cat->id }}">{{ $cat->name }}</option>
                        @endforeach
                    </select>
                </td>
                <td>
                    <select name="prices[${priceIndex}][distance_id]" class="form-control" required>
                        <option value="">Select</option>
                        @foreach ($distances as $dis)
                            <option value="{{ $dis->id }}">{{ $dis->title }}</option>
                        @endforeach
                    </select>
                </td>
                <td>
                    <input type="number" name="prices[${priceIndex}][price]" class="form-control" required>
                </td>
                <td>
                    <input type="number" name="prices[${priceIndex}][discount]" class="form-control" value="0">
                </td>
                <td>
                    <button type="button" class="btn btn-sm btn-danger removeRow">✕</button>
                </td>
            </tr>
        `);

            priceIndex++;
        });

        $(document).on('click', '.removeRow', function() {
            $(this).closest('tr').remove();
        });
    </script>
    {{-- Add Field --}}

    {{-- Image --}}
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
