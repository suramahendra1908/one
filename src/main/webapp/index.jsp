
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>ShopEase - Online Shopping Store</title>

    <link rel="stylesheet" href="style.css">
</head>

<body>

<!-- HEADER -->
<header class="header">

    <a href="#" class="logo">Shop<span>Ease.</span></a>

    <nav class="navbar">
        <a href="#home">Home</a>
        <a href="#products">Products</a>
        <a href="#about">About</a>
        <a href="#contact">Contact</a>
    </nav>

    <div class="header-right">
        <button class="cart-btn" id="open-cart">
            🛒 Cart <span id="cart-count">0</span>
        </button>
    </div>

</header>


<!-- HERO SECTION -->
<section class="hero" id="home">

    <div class="hero-content">

        <p class="subtitle">WELCOME TO SHOPEASE</p>

        <h1>Discover Your<br>
            Favorite Products</h1>

        <p>
            Shop the latest fashion, electronics,
            accessories and more at amazing prices.
        </p>

        <a href="#products" class="btn">Shop Now</a>

    </div>

</section>


<!-- FEATURES -->
<section class="features">

    <div class="feature">
        <h3>🚚 Free Delivery</h3>
        <p>On eligible orders</p>
    </div>

    <div class="feature">
        <h3>🔒 Secure Payment</h3>
        <p>Safe checkout</p>
    </div>

    <div class="feature">
        <h3>⭐ Quality Products</h3>
        <p>Great shopping experience</p>
    </div>

    <div class="feature">
        <h3>📞 Customer Support</h3>
        <p>We're here to help</p>
    </div>

</section>


<!-- PRODUCTS -->
<section class="products-section" id="products">

    <div class="section-heading">
        <p>OUR COLLECTION</p>
        <h2>Featured Products</h2>
    </div>

    <div class="shop-controls">

        <input
            type="text"
            id="search"
            placeholder="Search products..."
        >

        <select id="category-filter">
            <option value="all">All Categories</option>
            <option value="fashion">Fashion</option>
            <option value="electronics">Electronics</option>
            <option value="accessories">Accessories</option>
        </select>

    </div>

    <div class="product-container" id="product-list">

        <!-- Products generated using JavaScript -->

    </div>

</section>


<!-- ABOUT -->
<section class="about" id="about">

    <div class="about-content">

        <p>ABOUT US</p>

        <h2>Shopping Made Easy</h2>

        <p>
            ShopEase is your online shopping destination.
            Explore a wide range of products, enjoy a simple
            shopping experience and discover great deals.
        </p>

        <a href="#products" class="btn">Explore Products</a>

    </div>

</section>


<!-- NEWSLETTER -->
<section class="newsletter">

    <h2>Subscribe to Our Newsletter</h2>

    <p>Get updates about new products and offers.</p>

    <form id="newsletter-form">
        <input
            type="email"
            placeholder="Enter your email"
            required
        >

        <button type="submit">Subscribe</button>
    </form>

</section>


<!-- FOOTER -->
<footer id="contact">

    <div class="footer-content">

        <div>
            <h2>ShopEase.</h2>
            <p>Your favorite online shopping destination.</p>
        </div>

        <div>
            <h3>Quick Links</h3>
            <a href="#home">Home</a>
            <a href="#products">Products</a>
            <a href="#about">About</a>
        </div>

        <div>
            <h3>Contact</h3>
            <p>Email: support@shopease.com</p>
            <p>Phone: +91 9876543210</p>
        </div>

    </div>

    <p class="copyright">
        © 2026 ShopEase. All rights reserved.
    </p>

</footer>


<!-- CART SIDEBAR -->
<div class="overlay" id="overlay"></div>

<aside class="cart-sidebar" id="cart-sidebar">

    <div class="cart-header">
        <h2>Your Shopping Cart</h2>
        <button id="close-cart" class="close-btn">✕</button>
    </div>

    <div id="cart-items"></div>

    <div class="cart-footer">

        <div class="total">
            <span>Total:</span>
            <strong id="cart-total">₹0</strong>
        </div>

        <button class="checkout-btn" id="checkout-btn">
            Proceed to Checkout
        </button>

    </div>

</aside>


<!-- CHECKOUT MODAL -->
<div class="modal" id="checkout-modal">

    <div class="modal-content">

        <button class="close-modal" id="close-checkout">✕</button>

        <h2>Checkout</h2>

        <form id="checkout-form">

            <input
                type="text"
                placeholder="Full Name"
                required
            >

            <input
                type="email"
                placeholder="Email Address"
                required
            >

            <input
                type="tel"
                placeholder="Phone Number"
                required
            >

            <textarea
                placeholder="Delivery Address"
                required
            ></textarea>

            <select required>
                <option value="">Select Payment Method</option>
                <option value="cod">Cash on Delivery</option>
            </select>

            <button type="submit" class="btn">
                Place Order
            </button>

        </form>

    </div>

</div>


<script src="script.js"></script>

</body>
</html>
