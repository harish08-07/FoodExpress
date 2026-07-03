<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Restaurant"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user = (User)session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
    return;
}

List<Restaurant> restaurants =
(List<Restaurant>)request.getAttribute("restaurants");
%>

<!DOCTYPE html>

<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>FoodExpress | Restaurants</title>

<link rel="stylesheet"
href="${pageContext.request.contextPath}/css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<h1 class="section-title">

Popular Restaurants

</h1>

<p class="section-subtitle">

Choose your favourite restaurant and order delicious food.

</p>

<div class="restaurant-grid">

<%

if(restaurants != null && !restaurants.isEmpty()){

for(Restaurant r : restaurants){

%>

<div class="card restaurant-card">

<img
    class="restaurant-image"
    src="<%=request.getContextPath()%>/<%=r.getImageUrl()%>"
    alt="<%=r.getName()%>">
<div class="restaurant-content">

<h3>

<%= r.getName() %>

</h3>

<p>

📍 <%= r.getLocation() %>

</p>

<p>

🍽 <%= r.getCuisine() %>

</p>

<p>

⭐ <%= r.getRating() %>

</p>

<a

href="menu?restaurantId=<%= r.getId() %>"

class="btn btn-primary">

View Menu

</a>

</div>

</div>

<%

}

}else{

%>

<h2>

No Restaurants Available

</h2>

<%

}

%>

</div>

</div>

</section>

<jsp:include page="/includes/footer.jsp"/>

</body>

</html>