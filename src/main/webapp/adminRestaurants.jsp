<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Restaurant"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null || !"ADMIN".equalsIgnoreCase(user.getRole())){
    response.sendRedirect("login.jsp");
    return;
}

List<Restaurant> restaurants =
(List<Restaurant>)request.getAttribute("restaurants");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurant Management</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<h1 class="section-title">
🍽 Restaurant Management
</h1>

<p class="section-subtitle">
Manage restaurants available in FoodExpress.
</p>

<div class="admin-top">

<a href="addRestaurant.jsp" class="btn">
➕ Add Restaurant
</a>

</div>

<div class="table-container">

<table class="admin-table">

<thead>

<tr>

<th>Image</th>
<th>Name</th>
<th>Location</th>
<th>Cuisine</th>
<th>Rating</th>
<th>Actions</th>

</tr>

</thead>

<tbody>

<%

if(restaurants!=null && !restaurants.isEmpty()){

for(Restaurant restaurant : restaurants){

%>

<tr>

<td>

<img
class="admin-image"
src="<%=restaurant.getImageUrl()%>"
alt="<%=restaurant.getName()%>"
style="width:90px;height:70px;object-fit:cover;border-radius:10px;">
</td>

<td>
<strong><%=restaurant.getName()%></strong>
</td>

<td>
📍 <%=restaurant.getLocation()%>
</td>

<td>
🍽 <%=restaurant.getCuisine()%>
</td>

<td>
⭐ <%=restaurant.getRating()%>
</td>

<td>

<div class="action-buttons">

<a
href="editRestaurant?id=<%=restaurant.getId()%>"
class="btn btn-small">

✏ Edit

</a>

<a
href="deleteRestaurant?id=<%=restaurant.getId()%>"
class="btn btn-small btn-danger"
onclick="return confirm('Delete this restaurant?');">

🗑 Delete

</a>

</div>

</td>

</tr>

<%

}

}else{

%>

<tr>

<td colspan="6" style="text-align:center;padding:30px;">

No Restaurants Found

</td>

</tr>

<%

}

%>

</tbody>

</table>

</div>

</div>

</section>

<jsp:include page="/includes/footer.jsp"/>

</body>
</html>