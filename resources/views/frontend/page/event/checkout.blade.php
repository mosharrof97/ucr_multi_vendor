@extends('frontend.partial.layout')
@section('content')
    <!-- Page Header -->
    <x-bannar :image="asset(banner())" title="Checkout" highlight="Page" :breadcrumbs="[['label' => 'Home', 'url' => route('home')], ['label' => 'Checkout']]" />

    <div class="container mb-5">
        <div class="">
            <h4 class="mt-4">Checkout</h4>
            <hr>
        </div>
        <form action="{{ route('checkout.store', $cart['event_slug']) }}" method="post" enctype="multipart/form-data">
            @csrf
            <input type="hidden" name="event_slug" value="{{ $cart['event_slug'] }}">
            <input type="hidden" name="ticket_slug" value="{{ $cart['ticket_slug'] }}">
            <div class="row">
                <div class="col-md-8 col-lg-9 col-xxl-10">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="firstName">First Name</label><span class="text-danger">*</span>
                                <input type="text" class="form-control" name="firstName" id="firstName" placeholder="" required>

                                @error('firstName')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>

                        <div class="col-md-6">
                            <div class="form-group">
                                <label for="lastName">Last Name</label><span class="text-danger">*</span>
                                <input type="text" class="form-control" name="lastName" id="lastName" placeholder="" required>

                                @error('lastName')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>


                        <div class="col-md-12">
                            <div class="form-group">
                                <label for="phone">Phone Number</label><span class="text-danger">*</span>
                                <input type="text" class="form-control" name="phone" id="phone"
                                    placeholder="01XXXXXXXXX" pattern="01[3-9][0-9]{8}" title="Your phone number"
                                    oninput="this.value = this.value.replace(/[^0-9]/g, '');" required>

                                @error('phone')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>

                        <div class="col-md-12">
                            <div class="form-group">
                                <label for="email">Email</label><span class="text-danger">*</span>
                                <input type="email" class="form-control" name="email" id="email"
                                    placeholder="yourname@email.com" required>

                                @error('email')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>

                        <div class="col-md-12">
                            <div class="form-group">
                                <label for="date_of_birth">Date Of Birth</label><span class="text-danger">*</span>
                                <input type="date" class="form-control" name="date_of_birth" id="date_of_birth" required>

                                @error('date_of_birth')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>

                        <div class="col-md-12">
                            <div class="form-group">
                                <label for="address">Full Address </label><span class="text-danger">*</span>
                                <input type="text" class="form-control" name="address" id="address" required>

                                @error('address')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>

                        @if ($cart['category'] == 'female' || $cart['category'] == 'Female')
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label for="nid">NID Number</label><span class="text-danger">*</span>
                                    <input type="text" class="form-control" name="nid" id="nid"
                                        placeholder="insert your NID number" pattern="\d{10}|\d{13}|\d{17}"
                                        title="10-digit or 17-digit NID number" inputmode="numeric"
                                        oninput="this.value = this.value.replace(/[^0-9]/g, '');" required>

                                    @error('nid')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>
                        @endif

                        <div class="col-md-12">
                            <div class="form-group">
                                <label for="">Gender</label><span class="text-danger">*</span>

                                <div class="">
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="gender" id="male"
                                            value="Male">
                                        <label class="form-check-label" for="male">
                                            Male
                                        </label>
                                    </div>
                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="gender" id="female"
                                            value="Female">
                                        <label class="form-check-label" for="female">
                                            Female
                                        </label>
                                    </div>
                                </div>

                                @error('gender')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>


                        <div class="col-md-12">
                            <div class="form-group">
                                <label for="">T-shirt</label><span class="text-danger">*</span>

                                <div class="">

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="11_12_years"
                                            value='3–4 Years – chest 26", length 18"'>
                                        <label class="form-check-label" for="3_4_years">
                                            3–4 Years – chest 26", length 18"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="5_6_years"
                                            value='5–6 Years – chest 28", length 19"'>
                                        <label class="form-check-label" for="5_6_years">
                                            5–6 Years – chest 28", length 19"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="7_8_years"
                                            value='7–8 Years – chest 30", length 20"'>
                                        <label class="form-check-label" for="7_8_years">
                                            7–8 Years – chest 30", length 20"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="9_10_years"
                                            value='9–10 Years – chest 32", length 22"'>
                                        <label class="form-check-label" for="9_10_years">
                                            9–10 Years – chest 32", length 22"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="11_12_years"
                                            value='11–12 Years – chest 34", length 24"'>
                                        <label class="form-check-label" for="11_12_years">
                                            11–12 Years – chest 34", length 24"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="XS"
                                            value='XS – chest 36", length 25"'>
                                        <label class="form-check-label" for="XS">
                                            XS – chest 36", length 25"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="S"
                                            value='S – chest 38", length 26"'>
                                        <label class="form-check-label" for="S">
                                            S – chest 38", length 26"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="M"
                                            value='M – chest 40", length 27"'>
                                        <label class="form-check-label" for="M">
                                            M – chest 40", length 27"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="L"
                                            value='L – chest 42", length 28"'>
                                        <label class="form-check-label" for="L">
                                            L – chest 42", length 28"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="XL"
                                            value='XL – chest 44", length 29"'>
                                        <label class="form-check-label" for="XL">
                                            XL – chest 44", length 29"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="2XL"
                                            value='2XL – chest 46", length 30"'>
                                        <label class="form-check-label" for="2XL">
                                            2XL – chest 46", length 30"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="3XL"
                                            value='3XL – chest 48", length 31"'>
                                        <label class="form-check-label" for="3XL">
                                            3XL – chest 48", length 31"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="4XL"
                                            value='4XL – chest 50", length 32"'>
                                        <label class="form-check-label" for="4XL">
                                            4XL – chest 50", length 32"
                                        </label>
                                    </div>

                                    <div class="form-check">
                                        <input class="form-check-input" type="radio" name="tshirt" id="5XL"
                                            value='5XL – chest 52", length 33"'>
                                        <label class="form-check-label" for="5XL">
                                            5XL – chest 52", length 33"
                                        </label>
                                    </div>

                                </div>

                                @error('tshirt')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div>
                        @if ($cart['category'] == 'student' || $cart['category'])
                            <div class="col-md-12">
                                <div class="form-group">
                                    <label for="institute">School/College/University Name</label><span
                                        class="text-danger">*</span>
                                    <input type="text" class="form-control" name="institute" id="institute"
                                        placeholder="">

                                    @error('institute')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>

                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="studentId">Upload Student ID</label><span class="text-danger">*</span>
                                    <input type="file" class="form-control" name="studentId" id="studentId"
                                        placeholder="">

                                    @error('studentId')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>
                        @endif

                        @if ($cart['category'] == 'female' || $cart['category'] == 'Female')
                            <div class="col-md-6">
                                <div class="form-group">
                                    <label for="uploadNID">Upload NID</label><span class="text-danger">*</span>
                                    <input type="file" class="form-control" name="uploadNID" id="uploadNID"
                                        placeholder="">

                                    @error('uploadNID')
                                        <span class="text-danger">{{ $message }}</span>
                                    @enderror
                                </div>
                            </div>
                        @endif

                        {{-- <div class="col-md-6">
                            <div class="form-group">
                                <label for="image">Image</label><span class="text-danger">*</span>
                                <input type="file" class="form-control" name="image" id="image"
                                    placeholder="">

                                @error('image')
                                    <span class="text-danger">{{ $message }}</span>
                                @enderror
                            </div>
                        </div> --}}
                    </div>
                </div>

                <div class="col-md-4 col-lg-3 col-xxl-2">
                    <h4>Your order</h4>
                    <table class="table">
                        <thead class="table-light">
                            <tr>
                                <th class="text-start">Event</th>
                                <th class="text-right">Subtotal</th>
                            </tr>
                        </thead>
                        {{-- <tbody>
                            <tr>
                                <td class="text-start">
                                    <input type="text" name="coupon_id" id="coupon_id" class="form-comtrol"
                                        placeholder="Coupon">
                                </td>
                                <td class="text-right">
                                    <input type="button" id="apply" class="btn btn-primary"  value="Apply">
                                </td>
                            </tr>
                            <script>
                                $(document).ready(function(){
                                    $('#apply').on('click', function(){
                                        let coupon = $('#coupon_id').val();
                                        $.ajex(
                                            data(
                                                url:"{{ route('company.coupon.api') }}",
                                            )
                                        )
                                    })
                                })
                            </script>
                            <tr>
                                <td class="text-start">{{ $event->name }}</td>
                                <td class="text-right">৳{{ $event->price }}</td>
                            </tr>
                            <tr>
                                <td class="text-start fw-semibold">Subtotal</td>
                                <td class="text-right fw-semibold">৳{{ $event->price }}</td>
                            </tr> --}}

                        {{-- <tr>
                                <td class="text-start text-danger">Discount</td>
                                <td class="text-right text-danger">৳{{ $event->discount }}</td>
                            </tr> --}}

                        {{-- <tr class="table-success">
                                <td class="text-start fw-bold">Total</td>
                                <td class="text-right fw-bold">৳{{ $event->price - $event->discount }}</td>
                            </tr>
                        </tbody> --}}

                        <tbody id="cart-body">
                            <tr>
                                <td>Event</td>
                                <td class="text-end">{{ $cart['event_name'] }}</td>
                            </tr>
                            <tr>
                                <td>Category</td>
                                <td class="text-end">{{ $cart['category'] }}</td>
                            </tr>
                            <tr>
                                <td>Distance</td>
                                <td class="text-end">{{ $cart['distance'] }}</td>
                            </tr>
                            <tr>
                                <td class="text-start">
                                    <input type="text" name="coupon" id="coupon" class="form-control"
                                        placeholder="coupon">
                                </td>
                                <td class="text-right">
                                    <input type="button" id="apply" class="btn btn-primary" value="Apply">
                                </td>
                            </tr>

                            <tr>
                                <td class="text-start">Price</td>
                                <td class="text-end">৳{{ $cart['price'] }}</td>
                            </tr>

                            @if($cart['discount'] > 0)
                                <tr class="text-danger">
                                    <td>Discount</td>
                                    <td class="text-end">-৳{{ $cart['discount'] }}</td>
                                </tr>
                            @endif

                            <tr class="fw-bold">
                                <td>Subtotal</td>
                                <td class="text-end">৳{{ $cart['total'] }}</td>
                            </tr>

                            <tr class="table-success fw-bold">
                                <td>Total</td>
                                <td id="total-amount" class="text-end">৳{{ $cart['total'] }}</td>
                            </tr>
                            {{-- <tr>
                                <td class="text-start fw-semibold">Discount</td>
                                <td class="text-right fw-semibold">৳{{ $event->discount }}</td>
                            </tr> --}}
                            {{-- <tr>
                                <td class="text-start fw-semibold">Subtotal</td>
                                <td class="text-right fw-semibold">৳{{ $event->price }}</td>
                            </tr>

                            <tr class="table-success">
                                <td class="text-start fw-bold">Total</td>
                                <td id="total-amount" class="text-right fw-bold">৳{{ $event->price - $event->discount }}
                                </td>
                            </tr> --}}
                        </tbody>

                        <script>
                            $(document).ready(function() {
                                $('#apply').on('click', function() {
                                    let coupon = $('#coupon').val().trim();

                                    if (coupon === '') {
                                        alert('Please enter a coupon code');
                                        return;
                                    }

                                    $.ajax({
                                        url: "{{ route('company.coupon.api') }}",
                                        type: "GET",
                                        data: {
                                            coupon: coupon,
                                        },
                                        success: function(response) {
                                            let coupon = response.coupon;
                                            if (coupon) {
                                                $('#coupon-row').remove();

                                                let price = {{ $cart['total'] }};
                                                let discount = parseFloat(coupon.discount);
                                                let discountAmount = coupon.discount_type == 1 ? (price *
                                                    discount) / 100 : discount;
                                                let total = price - discountAmount;

                                                let couponRow = `
                                                        <tr id="coupon-row">
                                                            <td class="text-start fw-semibold">Coupon</td>
                                                            <td class="text-end">৳${discountAmount}</td>
                                                        </tr>
                                                    `;
                                                $('#cart-body tr').eq(7).before(couponRow);

                                                $('#total-amount').text('৳' + total);
                                                $('#amount').val(total);
                                            } else {
                                                alert('Invalid coupon code');
                                                $('#coupon_id').val('');
                                            }
                                        },
                                        error: function() {
                                            alert('Server error. Please try again.');
                                        }
                                    });
                                });
                            });
                        </script>

                    </table>

                    {{-- <div class="form-group">
                        <input type="hidden" name="amount" id="amount"
                            value="{{ $cart['total'] }}">
                        <label for="">Payment Method</label><span class="text-danger">*</span>

                        <div class="">
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="payment_method" id="bkash"
                                    value="Bkash">
                                <label class="form-check-label" for="bkash"
                                    style="margin: 0px 0px 0px 5px;">Bkash</label>
                                <label class="form-check-label ms-1" for="bkash"><img
                                        src="{{ asset('assets/img/payment_method/bkash.png') }}" class=""
                                        alt="" style="width: 30px; margin: 0px 0px 0px 5px;"></label>
                            </div>
                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="payment_method" id="nagad"
                                    value="Nagad">
                                <label class="form-check-label" for="nagad"
                                    style="margin: 0px 0px 0px 5px;">Nagad</label>
                                <label class="form-check-label ms-1" for="nagad"><img
                                        src="{{ asset('assets/img/payment_method/nagad.png') }}" class=""
                                        alt="" style="width: 30px; margin: 0px 0px 0px 5px;"></label>
                            </div>

                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="payment_method" id="Rocket"
                                    value="Rocket">
                                <label class="form-check-label" for="Rocket"
                                    style="margin: 0px 0px 0px 5px;">Rocket</label>
                                <label class="form-check-label ms-1" for="Rocket"><img
                                        src="{{ asset('assets/img/payment_method/rocket.png') }}" class=""
                                        alt="" style="width: 30px; margin: 0px 0px 0px 5px;"></label>
                            </div>

                            <div class="form-check">
                                <input class="form-check-input" type="radio" name="payment_method" id="Upay"
                                    value="Upay">
                                <label class="form-check-label" for="Upay"
                                    style="margin: 0px 0px 0px 5px;">Upay</label>
                                <label class="form-check-label ms-1" for="Upay"><img
                                        src="{{ asset('assets/img/payment_method/upay.png') }}" class=""
                                        alt="" style="width: 30px; margin: 0px 0px 0px 5px;"></label>
                            </div>
                        </div>

                        @error('gender')
                            <span class="text-danger">{{ $message }}</span>
                        @enderror
                    </div> --}}

                    <div class="form-group">
                        <button type="submit" class="btn btn-primary" style="width: 100%;">Pay Now</button>
                    </div>
                </div>
            </div>

        </form>
    </div>
@endsection
