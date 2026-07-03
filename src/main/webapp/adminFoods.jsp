<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.Map"%>
<%@ page import="java.util.HashMap"%>
<%@ page import="com.swiggy.model.Food"%>
<%@ page import="com.swiggy.model.Restaurant"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user = (User) session.getAttribute("user");

if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
    response.sendRedirect("login.jsp");
    return;
}

List<Food> foods = (List<Food>) request.getAttribute("foods");
List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");

Map<Integer, String> restaurantMap = new HashMap<>();

if (restaurants != null) {
    for (Restaurant restaurant : restaurants) {
        restaurantMap.put(restaurant.getId(), restaurant.getName());
    }
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodExpress | Food Management</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<h1 class="section-title">
🍔 Food Management
</h1>

<p class="section-subtitle">
Manage all food items available in FoodExpress.
</p>

<div class="admin-top" style="margin-bottom:25px;">

<a href="addFood" class="btn">

➕ Add Food

</a>

</div>

<div class="table-container">

<table class="admin-table">

<thead>

<tr>

<th>Image</th>

<th>Restaurant</th>

<th>Food</th>

<th>Price</th>

<th>Category</th>

<th>Type</th>

<th>Status</th>

<th>Actions</th>

</tr>

</thead>

<tbody>

<%

if(foods != null && !foods.isEmpty()){

for(Food food : foods){

%>

<tr>

<td>

<img
class="admin-image"
src="<%=food.getImageUrl()%>"
alt="<%=food.getName()%>"
style="width:90px;height:70px;object-fit:cover;border-radius:10px;">
</td>

<td>

<%= restaurantMap.get(food.getRestaurantId()) %>

</td>

<td>

<strong><%= food.getName() %></strong>

</td>

<td>

₹ <%= food.getPrice() %>

</td>

<td>

<%= food.getCategory() %>

</td>

<td>

<%= food.isVeg() ? "🥗 Veg" : "🍗 Non Veg" %>

</td>

<td>

<%= food.getStatus() %>

</td>

<td>

<div class="action-buttons">

<a
href="editFood?id=<%=food.getId()%>"
class="btn btn-small">

✏ Edit

</a>

<a
href="toggleFoodStatus?id=<%=food.getId()%>"
class="btn btn-small btn-danger">

<%= food.getStatus().equalsIgnoreCase("AVAILABLE")
? "🚫 Disable"
: "✅ Enable" %>

</a>

</div>

</td>

</tr>

<%

}

}else{

%>

<tr>

<td colspan="8" style="text-align:center;padding:30px;">

No Food Items Found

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