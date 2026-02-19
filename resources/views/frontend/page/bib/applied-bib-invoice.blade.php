<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Invoice - {{ getAdmin()->name }}</title>
    @if (getAdmin() && getAdmin()->favicon)
        <link rel="shortcut icon" type="image/x-icon" href="{{ asset(getAdmin()->favicon) }}">
    @endif
    <style>
        * {
            box-sizing: border-box;
            color: black;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
        }

        body {
            background-color: #f5f5f5;
            padding: 30px 0;
        }

        .container {
            max-width: 960px;
            margin: 0 auto;
            background: white;
            padding: 50px;
        }

        h2,
        h4 {
            margin-bottom: 10px;
        }

        .flex-between {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        @media (min-width: 768px) {
            .col-md-6 {
                flex: 0 0 auto;
                width: 50%;
            }

            .d-flex {
                display: flex;
                justify-content: space-between;
            }
        }

        .address {
            margin-bottom: 20px;
        }

        .table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        .table th,
        .table td {
            border: 1px solid #ddd;
            padding: 8px;
        }

        .table th {
            text-align: left;
            background-color: #f0f0f0;
        }

        .text-end {
            text-align: right;
        }

        .btn-download {
            display: inline-block;
            padding: 8px 16px;
            background-color: green;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            float: right;
            margin:2px;
        }
        
        .btn-back {
            display: inline-block;
            padding: 8px 16px;
            background-color: #df0606;
            color: white;
            text-decoration: none;
            border-radius: 4px;
            float: right;
            margin:2px;
        }

        img.logo {
            max-width: 140px;
            max-height: 100px;
        }
    </style>
</head>

<body>
    <div class="container" id="download">
        <div class="flex-between">
            <h2>Invoice</h2>
            <img src="{{ getAdminLogo() }}" alt="Logo" class="logo">
        </div>

        <div class="">
            <table style="width: 100%;">
                <tr>
                    <td style="width: 48%; vertical-align: top;">
                        <h4>From</h4>
                        <p>                            
                            <strong>{{ getAdmin()->name }}</strong><br>
                            <strong>Phone:</strong> {{ getAdmin()->phone }}<br>
                            <strong>Email:</strong> {{ getAdmin()->email }}
                        </p>
                    </td>
                    <td style="width: 48%; vertical-align: top; float: right; text-align: left;">
                        <h4>Bill To</h4>
                        <p><strong>BIB:</strong>{{ $order->bib }}<br>
                            <strong>{{ $order->firstName . ' ' . $order->lastName }}</strong><br>
                            Address: {{ $order->address }}<br>
                            Phone: {{ $order->phone }}<br>
                            Email: {{ $order->email }}</p>
                    </td>
                </tr>
            </table>


        </div>

        <div class="address">
            <h4>Invoice Details</h4>
            <p><strong>Invoice #:</strong> {{ $order->invoice }}<br>
                <strong>Payment Method:</strong> {{ $order->payment_method }}<br>
                <strong>Account:</strong> {{ $order->account_number }}<br>
                <strong>Date:</strong> {{ $order->created_at->format('d-M-Y') }}
            </p>
            
            @if ($order->payment_status == '0')
                <span style="display: inline-block; font-size:14px; color:#df0606; margin-top:10px; padding:5px; border:4px solid #df0606;">No Payment</span>
            @elseif ($order->payment_status == '1')
                <span  style="display: inline-block; font-size:14px; color:#df0606; margin-top:10px; padding:5px; border:4px solid #df0606;">Pending</span>
            @elseif ($order->payment_status == '2')
                <span style="display: inline-block; font-size:14px; color:#00a791; margin-top:10px; padding:5px; border:4px solid #00a791;">Complete</span>
            @elseif ($order->payment_status == '3')
                <span style="display: inline-block; font-size:14px; color:#df0606; margin-top:10px; padding:5px; border:4px solid #df0606;">Incomplete</span>
            @else
                <span style="display: inline-block; font-size:14px; color:#df0606; margin-top:10px; padding:5px; border:4px solid #df0606;">Failed</span>
            @endif
        </div>

        <table class="table">
            <thead>
                <tr>
                    <th>SL</th>
                    <th>Ticket</th>
                    <th class="text-end">Price</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>1</td>
                    <td>{{ $order->event->name }}</td>
                    <td class="text-end">{{ $order->event->price }}</td>
                </tr>
                <tr>
                    <td colspan="2" class="text-end">Subtotal</td>
                    <td class="text-end">{{ $order->event->price }}</td>
                </tr>
                <tr>
                    @php
                        $discount = 0.0;

                        if ($order->coupon_id !== null && $order->coupon) {
                            $discount =
                                $order->coupon->discount_type == 1
                                    ? ($order->event->price * $order->coupon->discount) / 100
                                    : $order->coupon->discount;
                        }
                    @endphp
                    <td colspan="2" class="text-end">Discount</td>
                    <td class="text-end">{{ $discount }}</td>
                </tr>
                <tr>
                    <td colspan="2" class="text-end"><strong>Total</strong></td>
                    <td class="text-end"><strong>{{ $order->event->price - $discount }}.00</strong></td>
                </tr>
            </tbody>
        </table>
    </div>
    
    <div class="container" style="padding: 0px 50px 50px 50px;">
        <a href="{{ url()->previous() }}" class="btn-back">Back</a>
        <a href="javascript:void(0)" onclick="downloadDivAsPDF('download')" class="btn-download">Download</a>
    </div>
    
    <script src="{{ asset('assets/backend/js/print.js') }}"></script>
</body>

</html>
