<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>{{ $order->payment_method }} Payment</title>
    @if (getAdmin() && getAdmin()->favicon)
        <link rel="shortcut icon" type="image/x-icon" href="{{ asset(getAdmin()->favicon) }}">
    @endif
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="style.css">
    <style>
        body {
            background-color: #111421;
            color: white;
        }

        .payment-box {
            background: #222744;
            padding: 20px;
            border-radius: 10px;
            width: 100%;
            max-width: 400px;
        }

        .logo {
            width: 100px;
            border-radius: 5%;
        }

        .timer {
            background: #343751;
            padding: 5px 10px;
            border-radius: 5px;
            text-align: center;
            margin-bottom: 10px;
        }

        .details-box {
            background: #343751;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 10px;
        }

        .image-preview {
            width: 100%;
            max-height: 200px;
            object-fit: cover;
            border-radius: 5px;
            margin-top: 10px;
            display: none;
        }

        @media (max-width: 576px) {
            .payment-box {
                padding: 15px;
                width: 90%;
            }
        }
    </style>
</head>

<body>
    <div class="container d-flex justify-content-center align-items-center ">
        <div class="payment-box p-4 my-5" >
            <div class="text-center mb-3">
                <img src="{{ getAdminLogo() }}" class="logo" alt="{{ getAdmin()->name }}" style="height: 100px !important;">
                <h3 class="text-white">{{ getAdmin()->name }}</h3>
                <h5 class="text-white">
                    @if ($order->payment_method == 'Bkash')
                        <img src="{{ asset('assets/img/payment_method/bkash.png') }}" alt="" width="50">
                    @elseif ($order->payment_method == 'Nagad')
                        <img src="{{ asset('assets/img/payment_method/nagad.png') }}" alt="" width="50">
                    @elseif ($order->payment_method == 'Rocket')
                        <img src="{{ asset('assets/img/payment_method/rocket.png') }}" alt="" width="50">
                    @else
                        <img src="{{ asset('assets/img/payment_method/upay.png') }}" alt="" width="50">
                    @endif
                    <span class="ms-2">{{ $order->payment_method }} </span>
                </h5>
            </div>
            
            @include('components.message')
            
            <h4 class="text-white text-center">
                @if($order->payment_method == "Bkash" || $order->payment_method == 'Nagad')
                Make Payment
                
                @elseif($order->payment_method == "Rocket" || $order->payment_method == 'Upay')
                Send Money
                 @endif
            </h4>
            {{-- <div class="timer">08:40</div> --}}
            
            <form action="{{ route('payment.store', $order->slug) }}" method="post" enctype="multipart/form-data">
                @csrf
                <input type="hidden" name="slug" value="{{ $order->slug }}">
                <input type="hidden" name="orderId" value="{{ $order->id }}">

                <div class="details-box">
                    <p class="m-1">Account: 
                    
                    @if ($order->payment_method == 'Bkash')
                        <span class="fw-bold">01686644292</span>
                    @elseif ($order->payment_method == 'Nagad')
                        <span class="fw-bold">01686644292</span>
                    @elseif ($order->payment_method == 'Rocket')
                        <span class="fw-bold">018610101034</span>
                    @elseif ($order->payment_method == 'Upay')
                        <span class="fw-bold">01861010103</span>
                    @endif
                    
                        <button class="btn btn-sm btn-light copy-btn py-0">Copy</button>
                    </p>
                    <p class="m-1">Amount: <span class="fw-bold">{{ $order->amount }}</span> <button
                            class="btn btn-sm btn-light copy-btn py-0">Copy</button></p>
                </div>

                <div class="form-group mb-3">
                    <label class="text-white">Your {{ $order->payment_method }} Number:</label> <span class="text-danger">*</span>
                    <input type="text" class="form-control" name="account_number" placeholder="Ex. 01xxxxxxxxx">
                    @error('account_number')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>
                <div class="form-group mb-3">
                    <label class="text-white">Transaction ID</label><span class="text-danger">*</span>
                    <input type="text" class="form-control" name="transactionId"
                        placeholder="PLEASE INPUT YOUR TRANSACTION ID">
                    @error('transactionId')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                </div>

                <div class="form-group mb-3">
                    <label class="text-white">Upload receipt</label>
                    <input type="file" class="form-control" name="transaction_image" id="receiptUpload">
                    @error('transaction_image')
                        <span class="text-danger">{{ $message }}</span>
                    @enderror
                    <img id="receiptPreview" class="image-preview" alt="Receipt Preview">
                </div>
                <button class="btn btn-warning w-100">Submit</button>
            </form>
        </div>
    </div>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
        $(document).ready(function() {
            $('.copy-btn').click(function() {
                let text = $(this).prev().text();
                navigator.clipboard.writeText(text).then(() => {
                    alert('Copied: ' + text);
                });
            });

            $('#receiptUpload').change(function(event) {
                let file = event.target.files[0];
                if (file) {
                    let reader = new FileReader();
                    reader.onload = function(e) {
                        $('#receiptPreview').attr('src', e.target.result).show();
                    };
                    reader.readAsDataURL(file);
                }
            });
        });
    </script>
</body>

</html>
