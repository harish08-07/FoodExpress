<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user = (User)session.getAttribute("user");

if(user==null || !"ADMIN".equalsIgnoreCase(user.getRole())){
    response.sendRedirect("login.jsp");
    return;
}

int totalUsers=(Integer)request.getAttribute("totalUsers");
int totalRestaurants=(Integer)request.getAttribute("totalRestaurants");
int totalFoods=(Integer)request.getAttribute("totalFoods");
int totalOrders=(Integer)request.getAttribute("totalOrders");
double totalRevenue=(Double)request.getAttribute("totalRevenue");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>FoodExpress | Admin Dashboard</title>
<link rel="stylesheet" href="css/style.css">
</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<h1 class="section-title">📊 Admin Dashboard</h1>

<p class="section-subtitle">
Welcome back,
<strong><%= user.getName() %></strong> 👋
</p>

<div class="dashboard-grid">

<div class="card dashboard-card">
<h2>👥</h2>
<h3>Total Users</h3>
<h1><%= totalUsers %></h1>
</div>

<div class="card dashboard-card">
<h2>🍽</h2>
<h3>Restaurants</h3>
<h1><%= totalRestaurants %></h1>
</div>

<div class="card dashboard-card">
<h2>🍔</h2>
<h3>Foods</h3>
<h1><%= totalFoods %></h1>
</div>

<div class="card dashboard-card">
<h2>📦</h2>
<h3>Orders</h3>
<h1><%= totalOrders %></h1>
</div>

<div class="card dashboard-card revenue-card">
<h2>💰</h2>
<h3>Total Revenue</h3>
<h1>₹ <%= String.format("%.2f", totalRevenue) %></h1>
</div>

</div>

<br><br>

<div class="card" style="padding:35px;">

<h2 style="margin-bottom:20px;">⚡ Quick Actions</h2>

<div class="dashboard-actions">

<a href="adminRestaurants" class="btn">
🍽 Manage Restaurants
</a>

<a href="adminFoods" class="btn">
🍔 Manage Foods
</a>

<a href="adminOrders" class="btn">
📦 Manage Orders
</a>

</div>

</div>

</div>

</section>

<jsp:include page="/includes/footer.jsp"/>

</body>
</html>
