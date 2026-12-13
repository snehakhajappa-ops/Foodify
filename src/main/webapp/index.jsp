
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Foodify | Discover Good Food</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', sans-serif;
    background: #F8F5EE;
    color: #173F35;
}

a {
    text-decoration: none;
    color: inherit;
}

/* NAVBAR */
.navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 25px 8%;
    background: #F8F5EE;
}

.logo {
    font-size: 32px;
    font-weight: 800;
    letter-spacing: -1px;
    color: #173F35;
}

.logo span {
    color: #D98B54;
}

.nav-links {
    display: flex;
    gap: 35px;
    align-items: center;
}

.nav-links a {
    font-size: 15px;
    font-weight: 600;
    transition: 0.3s;
}

.nav-links a:hover {
    color: #D98B54;
}

.nav-register {
    background: #173F35;
    color: white !important;
    padding: 12px 24px;
    border-radius: 30px;
}

/* HERO SECTION */
.hero {
    min-height: 570px;
    padding: 65px 8%;
    display: grid;
    grid-template-columns: 1fr 1fr;
    align-items: center;
    gap: 55px;
}

.hero-content {
    max-width: 550px;
}

.tagline {
    color: #D98B54;
    font-size: 13px;
    font-weight: 700;
    letter-spacing: 3px;
    margin-bottom: 25px;
}

.hero h1 {
    font-size: clamp(45px, 5vw, 68px);
    line-height: 1.12;
    letter-spacing: -2px;
    margin-bottom: 25px;
    color: #173F35;
}

.hero h1 span {
    color: #D98B54;
}

.hero p {
    color: #686E68;
    font-size: 18px;
    line-height: 1.8;
    margin-bottom: 32px;
}

.primary-btn {
    display: inline-block;
    background: #173F35;
    color: white;
    padding: 16px 30px;
    border-radius: 30px;
    font-weight: 600;
    transition: 0.3s;
}

.primary-btn:hover {
    background: #D98B54;
    transform: translateY(-3px);
}

.hero-image {
    position: relative;
}

.hero-image img {
    width: 100%;
    height: 470px;
    object-fit: cover;
    border-radius: 180px 180px 20px 20px;
    box-shadow: 0 20px 45px rgba(23, 63, 53, 0.12);
}

.image-note {
    position: absolute;
    bottom: 25px;
    left: -30px;
    background: #F4D9A2;
    color: #173F35;
    padding: 18px 25px;
    border-radius: 14px;
    font-weight: 700;
}

/* SECTION COMMON */
.section {
    padding: 75px 8%;
}

.section-heading {
    text-align: center;
    margin-bottom: 45px;
}

.section-heading small {
    color: #D98B54;
    font-weight: 700;
    letter-spacing: 3px;
}

.section-heading h2 {
    font-size: 38px;
    margin-top: 12px;
    color: #173F35;
}

/* CATEGORY CARDS */
.categories {
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 22px;
}

.category-card {
    background: white;
    border-radius: 18px;
    overflow: hidden;
    transition: 0.3s;
    box-shadow: 0 8px 25px rgba(23, 63, 53, 0.06);
}

.category-card:hover {
    transform: translateY(-8px);
}

.category-card img {
    width: 100%;
    height: 190px;
    object-fit: cover;
}

.category-card h3 {
    padding: 18px;
    text-align: center;
    font-size: 18px;
}

/* FEATURE SECTION */
.feature {
    margin: 30px 8% 80px;
    background: #173F35;
    color: #F8F5EE;
    border-radius: 25px;
    padding: 65px;
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 45px;
    align-items: center;
}

.feature h2 {
    font-size: 40px;
    margin-bottom: 20px;
}

.feature p {
    color: #D9E1DA;
    line-height: 1.8;
    margin-bottom: 25px;
}

.feature img {
    width: 100%;
    height: 300px;
    object-fit: cover;
    border-radius: 18px;
}

/* FOOTER */
.footer {
    background: #102F28;
    color: #F8F5EE;
    padding: 35px 8%;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 20px;
}

.footer p {
    color: #C5D0C9;
    font-size: 14px;
}

.footer a:hover {
    color: #F4D9A2;
}

/* RESPONSIVE */
@media (max-width: 900px) {
    .hero {
        grid-template-columns: 1fr;
    }

    .hero-image img {
        height: 350px;
    }

    .categories {
        grid-template-columns: repeat(2, 1fr);
    }

    .feature {
        grid-template-columns: 1fr;
        padding: 35px;
    }
}

@media (max-width: 600px) {
    .navbar {
        flex-direction: column;
        gap: 20px;
    }

    .nav-links {
        gap: 18px;
    }

    .hero {
        padding-top: 35px;
    }

    .hero h1 {
        font-size: 43px;
    }

    .categories {
        grid-template-columns: 1fr 1fr;
        gap: 12px;
    }

    .category-card img {
        height: 130px;
    }

    .section-heading h2 {
        font-size: 29px;
    }

    .footer {
        flex-direction: column;
        text-align: center;
    }

    .image-note {
        left: 5px;
    }
}
</style>
</head>

<body>

<%
String context = request.getContextPath();
%>

<!-- NAVBAR -->
<nav class="navbar">

    <a href="<%= context %>/index.jsp" class="logo">
        Foodify
    </a>

    <div class="nav-links">
        <a href="<%= context %>/index.jsp">Home</a>

        <a href="<%= context %>/login.jsp">Login</a>

        <a href="<%= context %>/register.jsp" class="nav-register">
            Get Started
        </a>
    </div>

</nav>

<!-- HERO -->
<section class="hero">

    <div class="hero-content">

        <div class="tagline">
            A FRESH WAY TO DISCOVER FOOD
        </div>

        <h1>
            A little joy,<br>
            served on a <span>plate.</span>
        </h1>

        <p>
            Discover flavours, find your favourites, and make every meal
            special. Your next delicious experience starts here.
        </p>

        <a href="<%= context %>/restaurants" class="primary-btn">
            Explore Foodify →
        </a>

    </div>

    <div class="hero-image">

        <img
            src="https://images.unsplash.com/photo-1547592180-85f173990554?w=1000"
            alt="Fresh delicious food">

        <div class="image-note">
            Made for food lovers ♥
        </div>

    </div>

</section>

<!-- CATEGORIES -->
<section class="section">

    <div class="section-heading">

        <small>FOLLOW YOUR CRAVINGS</small>

        <h2>Explore by craving</h2>

    </div>

    <div class="categories">

        <a href="<%= context %>/restaurants" class="category-card">

            <img
                src="https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=600"
                alt="Indian biryani">

            <h3>Indian Flavours</h3>

        </a>

        <a href="<%= context %>/restaurants" class="category-card">

            <img
                src="https://images.unsplash.com/photo-1579751626657-72bc17010498?w=600"
                alt="Italian food">

            <h3>Italian</h3>

        </a>

        <a href="<%= context %>/restaurants" class="category-card">

            <img
                src="https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=600"
                alt="Burger">

            <h3>Burgers</h3>

        </a>

        <a href="<%= context %>/restaurants" class="category-card">

            <img
                src="https://images.unsplash.com/photo-1601050690597-df0568f70950?w=600"
                alt="Indian snacks">

            <h3>Desi Snacks</h3>

        </a>

    </div>

</section>

<!-- FEATURE -->
<section class="feature">

    <div>

        <h2>Good food brings people together.</h2>

        <p>
            From comforting classics to exciting new flavours, Foodify
            makes discovering your next favourite meal a delightful experience.
        </p>

        <a href="<%= context %>/restaurants" class="primary-btn">
            Discover Restaurants →
        </a>

    </div>

    <img
        src="https://images.unsplash.com/photo-1540189549336-e6e99c3679fe?w=1000"
        alt="Fresh colourful food bowl">

</section>

<!-- FOOTER -->
<footer class="footer">

    <a href="<%= context %>/index.jsp"
       class="logo"
       style="color: #F8F5EE;">
        Foodify
    </a>

    <p>Discover good food. Celebrate every bite.</p>

    <p>© 2026 Foodify. All rights reserved.</p>

</footer>

</body>
</html>
