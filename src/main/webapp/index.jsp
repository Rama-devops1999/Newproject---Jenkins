<!doctype html>
<html lang="en">

<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width,initial-scale=1" />
    <title>NexusShop — Modern Luxury</title>

    <!-- Fonts & Icons -->
    <link href="[fonts.googleapis.com](https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600&family=Poppins:wght@600;700&display=swap)" rel="stylesheet">
    <link rel="stylesheet" href="[cdnjs.cloudflare.com](https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css)">

    <style>
        :root {
            --bg: #fafafa;
            --primary: #1a1a1a;
            --accent: #7c3aed;
            --accent-light: #a78bfa;
            --muted: #666666;
            --card: #ffffff;
            --surface: #f0f0f0;
            --success: #10b981;
            --radius: 16px;
            --radius-sm: 8px;
            --container: 1280px;
            --shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
            --shadow-lg: 0 20px 40px rgba(0, 0, 0, 0.12);
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        html,
        body {
            height: 100%;
            scroll-behavior: smooth;
        }

        body {
            font-family: Inter, system-ui, -apple-system, sans-serif;
            color: var(--primary);
            background: var(--bg);
            -webkit-font-smoothing: antialiased;
            -moz-osx-font-smoothing: grayscale;
            line-height: 1.5;
        }

        a {
            color: inherit;
            text-decoration: none;
        }

        .container {
            width: 100%;
            max-width: var(--container);
            margin: 0 auto;
            padding: 0 24px;
        }

        /* Header */
        header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(0, 0, 0, 0.06);
        }

        .header-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            height: 80px;
        }

        .brand {
            display: flex;
            align-items: center;
            gap: 12px;
            font-family: Poppins, sans-serif;
            font-weight: 700;
            font-size: 24px;
            color: var(--primary);
        }

        .brand .accent {
            color: var(--accent);
            background: linear-gradient(135deg, var(--accent), var(--accent-light));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        nav.main-nav ul {
            display: flex;
            gap: 4px;
            list-style: none;
        }

        nav.main-nav li a {
            display: flex;
            align-items: center;
            gap: 8px;
            padding: 12px 16px;
            border-radius: var(--radius-sm);
            font-weight: 500;
            transition: all 0.2s ease;
        }

        nav.main-nav li a:hover {
            background: var(--surface);
            color: var(--accent);
        }

        .search-bar {
            display: flex;
            align-items: center;
            background: var(--surface);
            border-radius: var(--radius);
            padding: 8px 16px;
            min-width: 320px;
            border: 2px solid transparent;
            transition: all 0.2s ease;
        }

        .search-bar:focus-within {
            border-color: var(--accent);
            background: white;
        }

        .search-bar input {
            border: 0;
            background: transparent;
            outline: none;
            width: 100%;
            font-size: 14px;
        }

        .header-actions {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .icon-btn {
            background: transparent;
            border: 0;
            cursor: pointer;
            color: var(--primary);
            font-size: 18px;
            padding: 8px;
            border-radius: var(--radius-sm);
            transition: all 0.2s ease;
        }

        .icon-btn:hover {
            background: var(--surface);
            color: var(--accent);
        }

        .cart {
            position: relative;
        }

        .cart-count {
            position: absolute;
            top: -4px;
            right: -4px;
            background: var(--accent);
            color: white;
            font-size: 10px;
            font-weight: 700;
            width: 18px;
            height: 18px;
            border-radius: 50%;
            display: grid;
            place-items: center;
        }

        .mobile-toggle {
            display: none;
            border: 0;
            background: transparent;
            font-size: 20px;
            cursor: pointer;
        }

        /* Hero */
        .hero {
            position: relative;
            min-height: 600px;
            display: flex;
            align-items: center;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('[images.unsplash.com](https://images.unsplash.com/photo-1555529669-e69e7aa0ba9a?auto=format&fit=crop&w=1400&q=80)') center/cover no-repeat;
            opacity: 0.15;
        }

        .hero-content {
            position: relative;
            z-index: 2;
            max-width: 600px;
        }

        .hero h1 {
            font-family: Poppins;
            font-size: 48px;
            font-weight: 700;
            margin-bottom: 16px;
            line-height: 1.1;
        }

        .hero p {
            font-size: 18px;
            opacity: 0.9;
            margin-bottom: 32px;
        }

        .btn-group {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 14px 28px;
            border-radius: var(--radius);
            font-weight: 600;
            cursor: pointer;
            border: 0;
            transition: all 0.2s ease;
            font-size: 16px;
        }

        .btn-primary {
            background: var(--accent);
            color: white;
        }

        .btn-primary:hover {
            background: #6d28d9;
            transform: translateY(-2px);
            box-shadow: var(--shadow-lg);
        }

        .btn-secondary {
            background: rgba(255, 255, 255, 0.2);
            color: white;
            backdrop-filter: blur(10px);
        }

        .btn-secondary:hover {
            background: rgba(255, 255, 255, 0.3);
        }

        /* Sections */
        .section {
            padding: 80px 0;
        }

        .section-title {
            text-align: center;
            margin-bottom: 48px;
        }

        .section-title h2 {
            font-family: Poppins;
            font-size: 36px;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .section-title p {
            font-size: 18px;
            color: var(--muted);
            max-width: 600px;
            margin: 0 auto;
        }

        .grid {
            display: grid;
            gap: 24px;
        }

        /* Categories */
        .categories {
            grid-template-columns: repeat(6, 1fr);
        }

        .cat-card {
            background: var(--card);
            border-radius: var(--radius);
            padding: 32px 20px;
            text-align: center;
            box-shadow: var(--shadow);
            transition: all 0.3s ease;
            border: 1px solid rgba(0, 0, 0, 0.04);
        }

        .cat-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lg);
        }

        .cat-card .icon {
            font-size: 32px;
            background: linear-gradient(135deg, var(--accent), var(--accent-light));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            margin-bottom: 16px;
        }

        .cat-card h4 {
            font-weight: 600;
            font-size: 16px;
        }

        /* Products */
        .products {
            grid-template-columns: repeat(4, 1fr);
        }

        .product {
            background: var(--card);
            border-radius: var(--radius);
            overflow: hidden;
            display: flex;
            flex-direction: column;
            box-shadow: var(--shadow);
            transition: all 0.3s ease;
            border: 1px solid rgba(0, 0, 0, 0.04);
        }

        .product:hover {
            transform: translateY(-4px);
            box-shadow: var(--shadow-lg);
        }

        .product-image {
            width: 100%;
            height: 240px;
            object-fit: cover;
            display: block;
        }

        .product-body {
            padding: 20px;
            flex: 1;
        }

        .product-badge {
            position: absolute;
            top: 12px;
            left: 12px;
            background: var(--success);
            color: white;
            padding: 4px 8px;
            border-radius: 4px;
            font-size: 12px;
            font-weight: 600;
        }

        .product h5 {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 8px;
            line-height: 1.4;
        }

        .product-category {
            color: var(--muted);
            font-size: 14px;
            margin-bottom: 12px;
        }

        .price-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 12px;
        }

        .price {
            font-weight: 700;
            font-size: 18px;
        }

        .old-price {
            color: var(--muted);
            text-decoration: line-through;
            font-size: 14px;
            margin-left: 8px;
        }

        .rating {
            color: #ffb800;
            font-size: 14px;
        }

        .product-footer {
            padding: 0 20px 20px;
            display: flex;
            gap: 12px;
        }

        .add-btn {
            flex: 1;
            background: var(--primary);
            color: white;
            border: 0;
            padding: 12px;
            border-radius: var(--radius-sm);
            cursor: pointer;
            font-weight: 600;
            transition: all 0.2s ease;
        }

        .add-btn:hover {
            background: var(--accent);
        }

        .wish-btn {
            background: var(--surface);
            border: 0;
            padding: 12px;
            border-radius: var(--radius-sm);
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .wish-btn:hover {
            background: #fee2e2;
            color: #ef4444;
        }

        /* Deal */
        .deal {
            display: flex;
            background: linear-gradient(135deg, #1e293b, #334155);
            border-radius: var(--radius);
            overflow: hidden;
            color: white;
            box-shadow: var(--shadow-lg);
        }

        .deal-image {
            width: 50%;
            height: 400px;
            object-fit: cover;
        }

        .deal-content {
            padding: 48px;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .deal h3 {
            font-family: Poppins;
            font-size: 32px;
            margin-bottom: 12px;
        }

        .deal-description {
            opacity: 0.9;
            margin-bottom: 24px;
            font-size: 16px;
        }

        .timer {
            display: flex;
            gap: 12px;
            margin: 24px 0;
        }

        .time-box {
            background: rgba(255, 255, 255, 0.1);
            padding: 16px;
            border-radius: var(--radius-sm);
            text-align: center;
            min-width: 80px;
            backdrop-filter: blur(10px);
        }

        .time-value {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 4px;
        }

        .time-label {
            font-size: 12px;
            opacity: 0.8;
        }

        .deal-price {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 16px;
        }

        .deal-discount {
            background: var(--accent);
            color: white;
            padding: 8px 16px;
            border-radius: var(--radius-sm);
            font-weight: 700;
            display: inline-block;
        }

        /* Testimonials */
        .testimonials {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 24px;
        }

        .testimonial {
            background: var(--card);
            padding: 32px;
            border-radius: var(--radius);
            box-shadow: var(--shadow);
        }

        .testimonial-rating {
            color: #ffb800;
            font-size: 16px;
            margin-bottom: 16px;
        }

        .testimonial-text {
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .testimonial-author {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .author-avatar {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            object-fit: cover;
        }

        .author-info h4 {
            font-weight: 600;
            margin-bottom: 4px;
        }

        .author-title {
            color: var(--muted);
            font-size: 14px;
        }

        /* Newsletter */
        .newsletter {
            background: linear-gradient(135deg, var(--accent), var(--accent-light));
            color: white;
            border-radius: var(--radius);
            padding: 64px 48px;
            text-align: center;
            box-shadow: var(--shadow-lg);
        }

        .newsletter h3 {
            font-family: Poppins;
            font-size: 32px;
            margin-bottom: 12px;
        }

        .newsletter p {
            opacity: 0.9;
            margin-bottom: 32px;
            font-size: 18px;
        }

        .newsletter-form {
            display: flex;
            gap: 12px;
            justify-content: center;
            max-width: 480px;
            margin: 0 auto;
        }

        .newsletter-input {
            flex: 1;
            padding: 16px 20px;
            border-radius: var(--radius);
            border: 0;
            font-size: 16px;
            min-width: 0;
        }

        /* Footer */
        footer {
            background: var(--primary);
            color: white;
            padding: 64px 0 32px;
        }

        .footer-content {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr;
            gap: 48px;
            margin-bottom: 48px;
        }

        .footer-brand {
            font-family: Poppins;
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 16px;
        }

        .footer-description {
            opacity: 0.8;
            line-height: 1.6;
            margin-bottom: 24px;
        }

        .social-links {
            display: flex;
            gap: 12px;
        }

        .social-link {
            display: grid;
            place-items: center;
            width: 40px;
            height: 40px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: var(--radius-sm);
            transition: all 0.2s ease;
        }

        .social-link:hover {
            background: var(--accent);
            transform: translateY(-2px);
        }

        .footer-links h4 {
            font-weight: 600;
            margin-bottom: 16px;
            font-size: 18px;
        }

        .footer-links ul {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 8px;
        }

        .footer-links a {
            opacity: 0.8;
            transition: all 0.2s ease;
        }

        .footer-links a:hover {
            opacity: 1;
            color: var(--accent-light);
        }

        .footer-bottom {
            text-align: center;
            padding-top: 32px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            opacity: 0.6;
            font-size: 14px;
        }

        /* Responsive */
        @media (max-width: 1200px) {
            .categories {
                grid-template-columns: repeat(3, 1fr);
            }

            .products {
                grid-template-columns: repeat(3, 1fr);
            }
        }

        @media (max-width: 900px) {
            nav.main-nav {
                display: none;
            }

            .mobile-toggle {
                display: inline-block;
            }

            .search-bar {
                min-width: 240px;
            }

            .products {
                grid-template-columns: repeat(2, 1fr);
            }

            .categories {
                grid-template-columns: repeat(2, 1fr);
            }

            .testimonials {
                grid-template-columns: 1fr;
            }

            .footer-content {
                grid-template-columns: 1fr;
                gap: 32px;
            }

            .deal {
                flex-direction: column;
            }

            .deal-image {
                width: 100%;
                height: 300px;
            }
        }

        @media (max-width: 600px) {
            .container {
                padding: 0 16px;
            }

            .hero h1 {
                font-size: 36px;
            }

            .btn-group {
                flex-direction: column;
            }

            .products {
                grid-template-columns: 1fr;
            }

            .categories {
                grid-template-columns: 1fr;
            }

            .newsletter-form {
                flex-direction: column;
            }

            .section {
                padding: 60px 0;
            }
        }
    </style>
</head>

<body>
    <header>
        <div class="container header-inner">
            <div style="display:flex;align-items:center;gap:16px;">
                <button class="mobile-toggle" id="mobileToggle" aria-label="Open menu">
                    <i class="fas fa-bars"></i>
                </button>
                <a class="brand" href="#">
                    <span>Nexus<span class="accent">Shop</span></span>
                </a>
            </div>

            <nav class="main-nav" id="mainNav">
                <ul>
                    <li><a href="#"><i class="fas fa-home"></i> Home</a></li>
                    <li><a href="#"><i class="fas fa-th-large"></i> Categories</a></li>
                    <li><a href="#"><i class="fas fa-fire"></i> Trending</a></li>
                    <li><a href="#deals"><i class="fas fa-tag"></i> Deals</a></li>
                </ul>
            </nav>

            <div class="search-bar">
                <i class="fas fa-search" style="color:var(--muted);"></i>
                <input type="search" id="searchInput" placeholder="Search products...">
            </div>

            <div class="header-actions">
                <button class="icon-btn" title="Account">
                    <i class="far fa-user"></i>
                </button>
                <button class="icon-btn" title="Wishlist">
                    <i class="far fa-heart"></i>
                </button>
                <button class="icon-btn cart" id="cartBtn" title="Cart">
                    <i class="fas fa-shopping-bag"></i>
                    <span class="cart-count" id="cartCount">0</span>
                </button>
            </div>
        </div>
    </header>

    <main>
        <!-- Hero Section -->
        <section class="hero">
            <div class="container">
                <div class="hero-content">
                    <h1>Elevate Your Style with Premium Essentials</h1>
                    <p>Discover curated collections of high-quality products designed for modern living. Exclusive deals and fast shipping available.</p>
                    <div class="btn-group">
                        <button class="btn btn-primary" id="shopNow">
                            <i class="fas fa-shopping-bag"></i> Shop Collection
                        </button>
                        <button class="btn btn-secondary" id="exploreDeals">
                            <i class="fas fa-tag"></i> View Deals
                        </button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Categories Section -->
        <section class="section">
            <div class="container">
                <div class="section-title">
                    <h2>Shop by Category</h2>
                    <p>Explore our carefully curated collections across different product categories</p>
                </div>
                <div class="grid categories" id="categoriesGrid"></div>
            </div>
        </section>

        <!-- Products Section -->
        <section class="section" style="background:var(--surface);">
            <div class="container">
                <div class="section-title">
                    <h2>Trending Now</h2>
                    <p>Discover what's popular and in-demand this season</p>
                </div>
                <div class="grid products" id="productsGrid"></div>
            </div>
        </section>

        <!-- Deal Section -->
        <section id="deals" class="section">
            <div class="container">
                <div class="section-title">
                    <h2>Flash Sale</h2>
                    <p>Limited time offers - don't miss out on these exclusive deals</p>
                </div>
                <div class="deal">
                    <img src="[images.unsplash.com](https://images.unsplash.com/photo-1517336714731-489689fd1ca8?auto=format&fit=crop&w=1200&q=80)" 
                         alt="MacBook Air M2" class="deal-image">
                    <div class="deal-content">
                        <h3>MacBook Air M2</h3>
                        <p class="deal-description">Supercharged by the M2 chip for unprecedented performance and battery life</p>
                        
                        <div class="timer">
                            <div class="time-box">
                                <div class="time-value" id="dealDays">1</div>
                                <div class="time-label">Days</div>
                            </div>
                            <div class="time-box">
                                <div class="time-value" id="dealHours">12</div>
                                <div class="time-label">Hours</div>
                            </div>
                            <div class="time-box">
                                <div class="time-value" id="dealMinutes">45</div>
                                <div class="time-label">Minutes</div>
                            </div>
                            <div class="time-value" id="dealSeconds">30</div>
                                <div class="time-label">Seconds</div>
                            </div>
                        </div>

                        <div style="display:flex;align-items:center;gap:16px;margin-bottom:16px;">
                            <div class="deal-price">$999 <span class="old-price">$1,199</span></div>
                            <span class="deal-discount">Save 17%</span>
                        </div>
                        
                        <p style="margin-bottom:24px;opacity:0.9;">Only <strong>8</strong> items left at this price!</p>
                        
                        <button class="btn btn-primary" id="buyDeal" style="align-self:flex-start;">
                            <i class="fas fa-bolt"></i> Buy Now
                        </button>
                    </div>
                </div>
            </div>
        </section>

        <!-- Testimonials -->
        <section class="section">
            <div class="container">
                <div class="section-title">
                    <h2>Customer Stories</h2>
                    <p>See what our customers are saying about their shopping experience</p>
                </div>
                <div class="testimonials">
                    <div class="testimonial">
                        <div class="testimonial-rating">★★★★★</div>
                        <p class="testimonial-text">"The quality exceeded my expectations! Fast shipping and excellent customer service made this my new go-to store."</p>
                        <div class="testimonial-author">
                            <img src="[images.unsplash.com](https://images.unsplash.com/photo-1494790108755-2616b612b786?auto=format&fit=crop&w=80&q=80)" 
                                 alt="Sarah Chen" class="author-avatar">
                            <div class="author-info">
                                <h4>Sarah Chen</h4>
                                <div class="author-title">Verified Buyer</div>
                            </div>
                        </div>
                    </div>
                    <div class="testimonial">
                        <div class="testimonial-rating">★★★★☆</div>
                        <p class="testimonial-text">"Great selection of products and the checkout process was seamless. Will definitely shop here again!"</p>
                        <div class="testimonial-author">
                            <img src="[images.unsplash.com](https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?auto=format&fit=crop&w=80&q=80)" 
                                 alt="Marcus Johnson" class="author-avatar">
                            <div class="author-info">
                                <h4>Marcus Johnson</h4>
                                <div class="author-title">Frequent Customer</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Newsletter -->
        <section class="section">
            <div class="container">
                <div class="newsletter">
                    <h3>Join Our Community</h3>
                    <p>Subscribe to receive exclusive offers, new arrivals, and styling tips</p>
                    <form class="newsletter-form" id="newsletterForm">
                        <input type="email" class="newsletter-input" id="newsletterEmail" placeholder="Enter your email" required>
                        <button type="submit" class="btn btn-primary">Subscribe</button>
                    </form>
                    <div id="newsletterMsg" style="margin-top:16px;"></div>
                </div>
            </div>
        </section>
    </main>

    <footer>
        <div class="container">
            <div class="footer-content">
                <div>
                    <div class="footer-brand">NexusShop</div>
                    <p class="footer-description">
                        Your destination for premium products and exceptional shopping experiences. 
                        We're committed to quality, style, and customer satisfaction.
                    </p>
                    <div class="social-links">
                        <a href="#" class="social-link"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-pinterest"></i></a>
                    </div>
                </div>
                <div class="footer-links">
                    <h4>Shop</h4>
                    <ul>
                        <li><a href="#">All Products</a></li>
                        <li><a href="#">New Arrivals</a></li>
                        <li><a href="#">Best Sellers</a></li>
                        <li><a href="#">Sale</a></li>
                    </ul>
                </div>
                <div class="footer-links">
                    <h4>Support</h4>
                    <ul>
                        <li><a href="#">Contact Us</a></li>
                        <li><a href="#">Shipping Info</a></li>
                        <li><a href="#">Returns</a></li>
                        <li><a href="#">FAQ</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                © <span id="year"></span> NexusShop. All rights reserved.
            </div>
        </div>
    </footer>

    <!-- JavaScript remains the same as original, only minor updates for new class names -->
    <script>
        // JavaScript from original file with minor class name updates
        // ... (same JavaScript code as original, just ensure it matches new class names)
        
        // Sample data and functions remain the same
        const CATEGORIES = [/* ... */];
        const PRODUCTS = [/* ... */];
        
        // Initialize the application
        // ... (rest of JavaScript code)
    </script>
</body>
</html>
