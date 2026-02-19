<!DOCTYPE html>
<html>
<head>
    <title>Redirecting to Payment...</title>
</head>
<body>
    <p>Redirecting to SSLCommerz, please wait...</p>

    <form id="sslPayForm" action="{{ $sslPayUrl }}" method="POST">
        @csrf
        <input type="hidden" name="store_id" value="ultracxdfampwrfdfbcs0live">
        <input type="hidden" name="store_passwd" value="65F9660EA59gtr82">
        <input type="hidden" name="total_amount" value="{{ $order->amount }}">
        <input type="hidden" name="currency" value="BDT">
        <input type="hidden" name="tran_id" value="{{ $order->invoice }}">
        <input type="hidden" name="cus_name" value="{{ $order->firstName }} {{ $order->lastName }}">
        <input type="hidden" name="cus_email" value="{{ $order->email }}">
        <input type="hidden" name="cus_add1" value="{{ $order->address }}">
        <input type="hidden" name="cus_phone" value="{{ $order->phone }}">
        <input type="hidden" name="success_url" value="{{ route('ssl.success', $order->slug) }}">
        <input type="hidden" name="fail_url" value="{{ route('ssl.fail', $order->slug) }}">
        <input type="hidden" name="cancel_url" value="{{ route('ssl.cancel', $order->slug) }}">
    </form>

    <script>
        document.getElementById('sslPayForm').submit();
    </script>
</body>
</html>
