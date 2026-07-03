<%@ page import="com.swiggy.model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>&#127839; FoodExpress| Home</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<jsp:include page="includes/navbar.jsp"/>

<!-- ================= HERO ================= -->

<section class="hero">

<div class="container hero-container">


<h1>
Delicious Food Delivered
<br>
To Your Doorstep
</h1>

<p>
Order from your favourite restaurants.
Fresh Food | Fast Delivery | Best Prices
</p>

<div class="hero-actions">

    <form action="search" method="get" class="hero-search">

    <input
        type="text"
        name="search"
        placeholder="Search Pizza, Burger, Biryani..."
        required>
<button type="submit">
    &#128269; Search
</button>

</form>
    <a href="restaurants" class="hero-btn">
        Explore Restaurants
    </a>

</div>

</div>

</section>

<!-- ================= CATEGORIES ================= -->

<section class="section">

<div class="container">

<h2 class="section-title">
Popular Categories
</h2>

<p class="section-subtitle">
Choose your favourite food
</p>

<div class="category-grid">

<div class="category-card">

<img src="<%=request.getContextPath()%>/images/foods/pizza.png">
<h3>Pizza</h3>

<a href="restaurants" class="btn">
View
</a>

</div>

<div class="category-card">

<img src="images/foods/cheeseburgers.png">

<h3>Burger</h3>

<a href="restaurants" class="btn">
View
</a>

</div>

<div class="category-card">

<img src="images/foods/chicken-biryani.webp">

<h3>Biryani</h3>

<a href="restaurants" class="btn">
View
</a>

</div>

<div class="category-card">

<img src="images/foods/shawarma.png.webp">

<h3>Shawarma</h3>

<a href="restaurants" class="btn">
View
</a>

</div>

<div class="category-card">

<img src="images/foods/desserts.png">
<h3>Desserts</h3>

<a href="restaurants" class="btn">
View
</a>

</div>

<div class="category-card">

<img src="images/foods/drinks.png">
<h3>Drinks</h3>

<a href="restaurants" class="btn">
View
</a>

</div>

</div>

</div>

</section>
<!-- ================= POPULAR RESTAURANTS ================= -->

<section class="section">

<div class="container">

<h2 class="section-title">
Popular Restaurants
</h2>

<p class="section-subtitle">
Order from our most loved restaurants
</p>

<div class="restaurant-grid">

    <!-- Paradise -->

    <div class="restaurant-card">

        <img
        src="https://loremflickr.com/600/400/restaurant?lock=1"
        class="restaurant-image"
        alt="Paradise Biryani">

        <div class="restaurant-content">

            <h3>Paradise Biryani</h3>

            <p>Biryani &#8226; South Indian</p>

            <div class="restaurant-details">

                <span>&#9733; 4.8</span>

                <span>30-40 min</span>

            </div>

            <a href="restaurants" class="btn btn-block">
                View Menu
            </a>

        </div>

    </div>

    <!-- Pizza -->

    <div class="restaurant-card">

        <img
        src="https://loremflickr.com/600/400/pizza?lock=2"
        class="restaurant-image"
        alt="Pizza Hub">

        <div class="restaurant-content">

            <h3>Pizza Hub</h3>

            <p>Pizza &#8226; Italian</p>

            <div class="restaurant-details">

                <span>&#9733; 4.6</span>

                <span>25-35 min</span>

            </div>

            <a href="restaurants" class="btn btn-block">
                View Menu
            </a>

        </div>

    </div>

    <!-- Burger -->

    <div class="restaurant-card">

        <img
        src="https://loremflickr.com/600/400/burger?lock=3"
        class="restaurant-image"
        alt="Burger Point">

        <div class="restaurant-content">

            <h3>Burger Point</h3>

            <p>Burger &#8226; Fast Food</p>

            <div class="restaurant-details">

                <span>&#9733; 4.7</span>

                <span>20-30 min</span>

            </div>

            <a href="restaurants" class="btn btn-block">
                View Menu
            </a>

        </div>

    </div>

</div>

</div>

</section>

<!-- ================= WHY CHOOSE US ================= -->

<section class="section">

<div class="container">

<h2 class="section-title">
Why Choose FoodExpress?
</h2>

<p class="section-subtitle">
Fast • Fresh • Reliable
</p>

<div class="feature-grid">

<div class="feature-card">

<h2>150+</h2>

<h3>Restaurants</h3>

<p>
Top restaurants across multiple cuisines.
</p>

</div>

<div class="feature-card">

<h2>500+</h2>

<h3>Food Items</h3>

<p>
Delicious meals prepared fresh every day.
</p>

</div>

<div class="feature-card">

<h2>30 Min</h2>

<h3>Fast Delivery</h3>

<p>
Hot food delivered to your doorstep.
</p>

</div>

<div class="feature-card">

<h2>24×7</h2>

<h3>Support</h3>

<p>
Always ready to help our customers.
</p>

</div>

</div>

</div>

</section>


<!-- ================= CTA ================= -->

<section class="cta-section">

<div class="container">

<div class="cta-card">

<h2>
Ready To Order Delicious Food?
</h2>

<p>
Browse restaurants and enjoy your favourite meals today.
</p>

<a href="restaurants" class="btn">
Explore Restaurants
</a>

</div>

</div>

</section>

<jsp:include page="includes/footer.jsp"/>

</body>
</html>