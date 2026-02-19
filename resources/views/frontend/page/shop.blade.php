@extends('frontend.partial.layout')
@section('content')

    {{-- <section class="page-header">
        <div class="container">
            <h1 class="page-title">UCR <span class="text-gradient">Shop</span></h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="index.html">Home</a></li>
                    <li class="breadcrumb-item active">Shop</li>
                </ol>
            </nav>
        </div>
    </section> --}}

    <!-- Page Header -->
    <x-bannar 
        :image="asset(banner())"
        title="UCR" 
        highlight="Shop" 
        :breadcrumbs="[
            ['label' => 'Home', 'url' => route('home')], 
            ['label' => 'Shop']]" 
    />

    <section class="shop-section">
        <div class="container">
            <div class="row">
                <div class="col-lg-3 mb-4">
                    <div class="shop-sidebar">
                        <h5 class="sidebar-title">Categories</h5>
                        <ul class="category-list">
                            <li><a href="#" class="active">All Products</a></li>
                            <li><a href="#">T-Shirts</a></li>
                            <li><a href="#">Jerseys</a></li>
                            <li><a href="#">Accessories</a></li>
                            <li><a href="#">Gear</a></li>
                        </ul>
                    </div>
                </div>

                <div class="col-lg-9">
                    <div class="row mb-4">
                        <div class="col-12">
                            <div class="section-tag">OFFICIAL MERCHANDISE</div>
                            <h2 class="section-title">Featured <span class="text-gradient">Products</span></h2>
                            <div class="section-divider"></div>
                        </div>
                    </div>

                    <div class="row g-4">
                        <div class="col-md-6 col-lg-4">
                            <div class="product-card">
                                <div class="product-image">
                                    <img src="https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=600" alt="Product">
                                    <div class="product-badge">NEW</div>
                                </div>
                                <div class="product-content">
                                    <h4 class="product-title">UCR Performance T-Shirt</h4>
                                    <div class="product-price">৳1,500</div>
                                    <a href="contact.html" class="btn btn-product">Add to Cart</a>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <div class="product-card">
                                <div class="product-image">
                                    <img src="https://images.unsplash.com/photo-1622445275463-afa2ab738c34?w=600" alt="Product">
                                </div>
                                <div class="product-content">
                                    <h4 class="product-title">UCR Running Jersey</h4>
                                    <div class="product-price">৳2,200</div>
                                    <a href="contact.html" class="btn btn-product">Add to Cart</a>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <div class="product-card">
                                <div class="product-image">
                                    <img src="https://images.unsplash.com/photo-1556821840-3a63f95609a7?w=600" alt="Product">
                                </div>
                                <div class="product-content">
                                    <h4 class="product-title">UCR Running Cap</h4>
                                    <div class="product-price">৳800</div>
                                    <a href="contact.html" class="btn btn-product">Add to Cart</a>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <div class="product-card">
                                <div class="product-image">
                                    <img src="https://images.unsplash.com/photo-1574268484787-e39102d41f39?w=600" alt="Product">
                                </div>
                                <div class="product-content">
                                    <h4 class="product-title">UCR Water Bottle</h4>
                                    <div class="product-price">৳600</div>
                                    <a href="contact.html" class="btn btn-product">Add to Cart</a>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <div class="product-card">
                                <div class="product-image">
                                    <img src="https://images.unsplash.com/photo-1576566588028-4147f3842f27?w=600" alt="Product">
                                    <div class="product-badge">SALE</div>
                                </div>
                                <div class="product-content">
                                    <h4 class="product-title">UCR Training Shorts</h4>
                                    <div class="product-price">
                                        <span class="old-price">৳1,800</span>
                                        ৳1,400
                                    </div>
                                    <a href="contact.html" class="btn btn-product">Add to Cart</a>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-6 col-lg-4">
                            <div class="product-card">
                                <div class="product-image">
                                    <img src="https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=600" alt="Product">
                                </div>
                                <div class="product-content">
                                    <h4 class="product-title">UCR Sports Backpack</h4>
                                    <div class="product-price">৳3,500</div>
                                    <a href="contact.html" class="btn btn-product">Add to Cart</a>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="pagination-wrapper mt-5">
                        <nav aria-label="Product pagination">
                            <ul class="pagination justify-content-center">
                                <li class="page-item disabled">
                                    <a class="page-link" href="#" tabindex="-1">Previous</a>
                                </li>
                                <li class="page-item active"><a class="page-link" href="#">1</a></li>
                                <li class="page-item"><a class="page-link" href="#">2</a></li>
                                <li class="page-item"><a class="page-link" href="#">3</a></li>
                                <li class="page-item">
                                    <a class="page-link" href="#">Next</a>
                                </li>
                            </ul>
                        </nav>
                    </div>
                </div>
            </div>
        </div>
    </section>

@endsection
