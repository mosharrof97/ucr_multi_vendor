@extends('frontend.partial.layout')
@section('content')
    {{-- <section class="page-header">
        <div class="container">
            <h1 class="page-title">Contact <span class="text-gradient">Us</span></h1>
            <nav aria-label="breadcrumb">
                <ol class="breadcrumb">
                    <li class="breadcrumb-item"><a href="index.html">Home</a></li>
                    <li class="breadcrumb-item active">Contact</li>
                </ol>
            </nav>
        </div>
    </section> --}}

    <!-- Page Header -->
    <x-bannar :image="asset(banner())" title="Contact" highlight="Us" :breadcrumbs="[['label' => 'Home', 'url' => route('home')], ['label' => 'Contact']]" />

    <section class="contact-section">
        <div class="container">
            <div class="row g-5">
                <div class="col-lg-4">
                    <div class="section-tag">GET IN TOUCH</div>
                    <h2 class="section-title mb-4">Let's <span class="text-gradient">Connect</span></h2>

                    <div class="contact-info-box">
                        <div class="contact-info-item">
                            <div class="contact-icon">
                                <i class="bi bi-geo-alt"></i>
                            </div>
                            <div class="contact-details">
                                <h5>Address</h5>
                                <p>K-59, South Badda, Gulshan<br>Dhaka-1212, Bangladesh</p>
                            </div>
                        </div>

                        <div class="contact-info-item">
                            <div class="contact-icon">
                                <i class="bi bi-telephone"></i>
                            </div>
                            <div class="contact-details">
                                <h5>Phone</h5>
                                <p>01758-950857</p>
                            </div>
                        </div>

                        <div class="contact-info-item">
                            <div class="contact-icon">
                                <i class="bi bi-envelope"></i>
                            </div>
                            <div class="contact-details">
                                <h5>Email</h5>
                                <p>bd.ultracamprunners@gmail.com</p>
                            </div>
                        </div>

                        <div class="contact-info-item">
                            <div class="contact-icon">
                                <i class="bi bi-clock"></i>
                            </div>
                            <div class="contact-details">
                                <h5>Office Hours</h5>
                                <p>Mon - Fri: 9:00 AM - 6:00 PM<br>Sat - Sun: 10:00 AM - 4:00 PM</p>
                            </div>
                        </div>
                    </div>

                    <div class="contact-social mt-4">
                        <h5 class="mb-3" style="color: var(--light-text); font-family: var(--font-heading);">Follow Us
                        </h5>
                        <div class="footer-social">
                            <a href="#" class="social-link"><i class="bi bi-facebook"></i></a>
                            <a href="#" class="social-link"><i class="bi bi-instagram"></i></a>
                            <a href="#" class="social-link"><i class="bi bi-twitter"></i></a>
                            <a href="#" class="social-link"><i class="bi bi-youtube"></i></a>
                        </div>
                    </div>
                </div>

                <div class="col-lg-8">
                    <div class="contact-form-wrapper">
                        <h3 class="form-title">Send us a Message</h3>
                        <form action="{{ route('contact.store') }}" method="post" class="contact-form">
                            @csrf
                            <div class="row g-3">
                                <div class="col-md-12">
                                    <div class="form-group">
                                        <label for="name">Your Name</label>
                                        <input type="text" class="form-control" id="name" name="name"
                                            placeholder="Enter your name" required>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="phone">Phone number</label>
                                        <input type="text" class="form-control" id="phone" name="phone"
                                            placeholder="Enter your phone number"
                                            oninput="this.value = this.value.replace(/[^0-9]/g, '')" maxlength="11"
                                            required>
                                    </div>
                                </div>

                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label for="email">Email Address</label>
                                        <input type="email" class="form-control" id="email" name="email"
                                            placeholder="Enter your email" required>
                                    </div>
                                </div>
                                <div class="col-12">
                                    <div class="form-group">
                                        <label for="subject">Subject</label>
                                        <input type="text" class="form-control" id="subject" name="subject"
                                            placeholder="What's this about?" required>
                                    </div>
                                </div>
                                <div class="col-12">
                                    <div class="form-group">
                                        <label for="message">Message</label>
                                        <textarea class="form-control" id="message" name="message" rows="6" placeholder="Your message here..." required></textarea>
                                    </div>
                                </div>
                                <div class="col-12">
                                    <button type="submit" class="btn btn-submit">Send Message <i
                                            class="bi bi-send ms-2"></i></button>
                                </div>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <section class="map-section">
        <div class="container-fluid p-0">
            <div class="map-wrapper">
                <iframe
                    src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3651.1905909418524!2d90.41694431542732!3d23.779524293428805!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3755c7a1b8a1c5cb%3A0x34d9f9a5c9b5a5b!2sBadda%2C%20Dhaka!5e0!3m2!1sen!2sbd!4v1234567890123"
                    width="100%" height="500" style="border:0;" allowfullscreen="" loading="lazy">
                </iframe>
            </div>
        </div>
    </section>
@endsection
