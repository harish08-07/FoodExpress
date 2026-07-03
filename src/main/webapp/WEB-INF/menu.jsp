<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Restaurant"%>
<%@ page import="com.swiggy.model.Food"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user = (User)session.getAttribute("user");

if(user == null){
    response.sendRedirect("../login.jsp");
    return;
}

Restaurant restaurant = (Restaurant)request.getAttribute("restaurant");
List<Food> foods = (List<Food>)request.getAttribute("foods");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title><%=restaurant.getName()%></title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<div class="restaurant-banner card">

<h1><%=restaurant.getName()%></h1>

<p>📍 <%=restaurant.getLocation()%></p>

<p>
🍽 <%=restaurant.getCuisine()%>
&nbsp;&nbsp; ⭐ <%=restaurant.getRating()%>
</p>

</div>

<div class="food-grid">

<%

if(foods != null && !foods.isEmpty()){

for(Food food : foods){

%>

<div class="food-card">
<img
    class="food-image"
    src="<%=food.getImageUrl()%>"
    alt="<%=food.getName()%>">
<div class="food-content">

<h2 class="food-title">

<%=food.getName()%>

</h2>

<p class="food-category">

Category : <%=food.getCategory()%>

</p>

<div class="food-price">

₹ <%=food.getPrice()%>

</div>

<%

if(food.isVeg()){

%>

<span class="veg-badge">

🟢 Veg

</span>

<%

}else{

%>

<span class="nonveg-badge">

🔴 Non Veg

</span>

<%

}

%>

<br><br>

<a

class="btn btn-block"

href="addToCart?foodId=<%=food.getId()%>&restaurantId=<%=restaurant.getId()%>">

🛒 Add To Cart

</a>

</div>

</div>

<%

}

}else{

%>

<div class="empty-box">

<h2>

🍔 No Foods Available

</h2>

<p>

Please check again later.

</p>

</div>

<%

}

%>

</div>

</div>

</section>

<jsp:include page="/includes/footer.jsp"/>

</body>

</html>