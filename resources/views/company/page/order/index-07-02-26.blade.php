@extends('company.partial.layout')
@section('title')
    <h3>Contact List</h3>
@endsection
@section('content')
    <div class="card">
        <div class="card-header d-flex justify-content-between align-items-center">
            <div class="card-title">
                <span class="">Contact List</span> <span class="ms-5 text-danger">Total: {{ $orders->count() }}</span>
            </div>

            <form action="{{ route('company.order') }}" method="post">
                @csrf
                @method('get')
                <div class="d-flex justify-content-between">
                    <div class="form-group">
                        <select name="is_active" id="is_active" class="form-select">
                            <option value="">select active status</option>
                            <option value="1">Active</option>
                            <option value="0">In-Active</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <select name="payment_status" id="payment_status" class="form-select">
                            <option value="">select payment status</option>
                            <option value="0">No Payment</option>
                            <option value="1">Pending</option>
                            <option value="2">Complete</option>
                            <option value="3">InComplete</option>
                            <option value="4">Failed</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <input type="submit" class="btn btn-primary" value="Submit">
                    </div>
                </div>
            </form>
        </div>
        <div class="card-body">
            <!--<form action="{{ route('company.order.bulkDelete') }}" method="post">-->
            <!--    @csrf-->
            <!--    @method('DELETE')-->
            <div>
                <button type="submit" class="btn btn-danger" id="delete-btn" disabled>Delete Selected</button>
            </div>
            <div class="table-responsive">
                <table class="table align-middle" id="excel">
                    <thead>
                        <tr>
                            <th><input type="checkbox" id="select-all" /></th>
                            <th>SL</th>
                            <th>Img</th>
                            <th style="min-width:130px;">Apply Date</th>
                            <th>Event Name</th>
                            <th>Coupon</th>
                            <th>Price</th>
                            <th>Pay amount</th>
                            <th>Name</th>
                            <th>Date of Birth</th>
                            <th>Phone</th>
                            <th>Email</th>
                            <th>Address</th>
                            <th>Category/ Gander/ T-shart</th>
                            <th>Payment Method</th>
                            <th>Payment Number</th>
                            <th>Transaction ID</th>
                            <th>Active Status/ Payment Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($orders as $key => $data)
                            <tr class="{{ $data->is_seen == false ? 'fw-bold' : '' }}">
                                <td>
                                    <input type="checkbox" name="ids[]" value="{{ $data->id }}"
                                        class="item-checkbox" />
                                </td>
                                <td>{{ $key + 1 }}</td>
                                <td></td>
                                <td>{{ $data->created_at->format('d-M-y') }}</td>
                                <td>{{ $data->event->name }}</td>
                                <td>
                                    {{ $data->coupon ? $data->coupon->name . '(' . $data->coupon->code . ')' : '' }}
                                </td>
                                <td>{{ $data->event->price }}</td>
                                <td>{{ $data->amount }}</td>
                                <td>{{ $data->firstName . ' ' . $data->lastName }}</td>
                                <td>{{ $data->date_of_birth->format('d-M-Y') }}</td>
                                <td>{{ $data->phone }}</td>
                                <td>{{ $data->email }}</td>
                                <td>{{ $data->address }}</td>
                                <td>
                                    <span class="badge rounded-pill text-bg-info">{{ $data->event->category_name }}</span>
                                    <span class="badge rounded-pill text-bg-info">{{ $data->gender }}</span>
                                    <span class="badge rounded-pill text-bg-info">{{ $data->tshirt }}</span>
                                </td>

                                <td>{{ $data->payment_method }}</td>
                                <td>{{ $data->account_number }}</td>
                                <td>{{ $data->transactionId }}</td>

                                <td>
                                    <span
                                        class="badge rounded-pill text-bg-info">{{ $data->is_active == true ? 'Active' : 'In_Active' }}</span>

                                    @if ($data->payment_status == '0')
                                        <span class="badge rounded-pill text-bg-danger">No Payment</span>
                                    @elseif ($data->payment_status == '1')
                                        <span class="badge rounded-pill text-bg-info">Pending</span>
                                    @elseif ($data->payment_status == '2')
                                        <span class="badge rounded-pill text-bg-success">Complete</span>
                                    @elseif ($data->payment_status == '3')
                                        <span class="badge rounded-pill text-bg-warning"> Incomplete</span>
                                    @else
                                        <span class="badge rounded-pill text-bg-danger">Failed</span>
                                    @endif

                                </td>

                                <td style="width:100px">
                                    <a href="{{ route('company.order.show', $data->slug) }}"
                                        class="btn {{ $data->is_seen == false ? 'btn-info' : 'btn-success' }} is_seen m-1">view</a>



                                    <a href="{{ route('company.order.edit', $data->slug) }}"
                                        class="btn btn-primary m-1">edit</a>
                                    <a href="{{ route('company.order.delete', $data->slug) }}"
                                        class="btn btn-danger m-1">Delete</a>
                                    @if ($data->payment_status == '1')
                                        <form action="{{ route('company.order.complete', $data->slug) }}" method="post">
                                            @csrf
                                            @method('PUT')
                                            <input type="submit" value="Complete" class="btn btn-primary m-1">
                                        </form>
                                    @endif
                                </td>
                            </tr>
                        @endforeach
                    </tbody>
                </table>

            </div>
            <!--</form>-->
        </div>
    </div>
    <div>
        <button class="btn btn-success" onclick="exportWithImages()">Export Excel</button>
    </div>

    <script>
        document.getElementById('select-all').onclick = function() {
            let checkboxes = document.getElementsByName('ids[]');
            for (let checkbox of checkboxes) {
                checkbox.checked = this.checked;
            }
        };
    </script>
    <script>
        const checkboxes = document.querySelectorAll('.item-checkbox');
        const deleteBtn = document.getElementById('delete-btn');
        const selectAll = document.getElementById('select-all');

        function toggleDeleteButton() {
            let anyChecked = Array.from(checkboxes).some(checkbox => checkbox.checked);
            deleteBtn.disabled = !anyChecked;
        }

        checkboxes.forEach(checkbox => {
            checkbox.addEventListener('change', toggleDeleteButton);
        });

        selectAll.addEventListener('change', function() {
            checkboxes.forEach(checkbox => {
                checkbox.checked = this.checked;
            });
            toggleDeleteButton();
        });
    </script>


    <script>
        $(document).ready(function() {
            $('.is_seen').click(function() {
                var status = $(this).val();
                var slug = $(this).data('id');
                console.log(id);
                console.log(status);


                $.ajax({
                    type: 'PUT',
                    url: "{{ route('company.order.seen') }}",
                    data: {
                        _token: '{{ csrf_token() }}',
                        slug: slug
                    },

                    success: function(response) {
                        console.log(response);
                        showToast(response, 'success');
                    },
                    error: function(xhr, status, error) {
                        console.log(error);
                    }
                });
            });





            postContent('.about-content', 75)

            function postContent(selector, length) {
                $(selector).each(function() {
                    let fullText = $(this).html().trim();
                    let maxLength = length;

                    if (fullText.length > maxLength) {
                        let truncatedText = fullText.substring(0, maxLength) + '......';
                        $(this).html(truncatedText);
                    }
                });
            }

        });
    </script>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/exceljs/4.3.0/exceljs.min.js"></script>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/FileSaver.js/2.0.5/FileSaver.min.js"></script>
    <script>
        async function exportWithImages() {
            const table = document.getElementById('excel');
            const workbook = new ExcelJS.Workbook();
            const worksheet = workbook.addWorksheet('Event Order List');

            const headers = Array.from(table.querySelectorAll('thead th')).map(th => th.innerText.trim());
            worksheet.addRow(headers);

            const rows = Array.from(table.querySelectorAll('tbody tr'));

            for (let r = 0; r < rows.length; r++) {
                const row = rows[r];
                const cells = Array.from(row.querySelectorAll('td'));
                const rowData = [];

                for (let c = 0; c < cells.length; c++) {
                    if (c === 2) {
                        rowData.push(null); // Placeholder for image
                    } else {
                        rowData.push(cells[c].innerText.trim());
                    }
                }

                const addedRow = worksheet.addRow(rowData);

                // Handle image securely
                const imgCell = cells[2].querySelector('img');
                if (imgCell && imgCell.src) {
                    let secureSrc = imgCell.src.replace(/^http:/i, 'https:');

                    try {
                        const imgBlob = await fetch(secureSrc).then(res => res.blob());
                        const reader = new FileReader();

                        await new Promise(resolve => {
                            reader.onloadend = function() {
                                const buffer = reader.result;
                                const imageId = workbook.addImage({
                                    buffer: buffer,
                                    extension: 'jpeg'
                                });

                                worksheet.addImage(imageId, {
                                    tl: {
                                        col: 2,
                                        row: r + 1
                                    },
                                    ext: {
                                        width: 60,
                                        height: 60
                                    }
                                });

                                resolve();
                            };
                            reader.readAsArrayBuffer(imgBlob);
                        });
                    } catch (err) {
                        console.error("Image fetch failed for:", secureSrc, err);
                    }
                }
            }

            const buffer = await workbook.xlsx.writeBuffer();
            const blob = new Blob([buffer], {
                type: 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'
            });
            saveAs(blob, 'event-sheet.xlsx');
        }
    </script>
@endsection
