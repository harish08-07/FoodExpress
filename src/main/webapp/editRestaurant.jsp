<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.swiggy.model.Restaurant"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user = (User) session.getAttribute("user");

if(user == null || !"ADMIN".equalsIgnoreCase(user.getRole())){
    response.sendRedirect("login.jsp");
    return;
}

Restaurant restaurant =
(Restaurant)request.getAttribute("restaurant");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>

FoodExpress | Edit Restaurant

</title>

<link rel="stylesheet"
href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<h1 class="section-title">

✏️ Edit Restaurant

</h1>

<p class="section-subtitle">

Update restaurant information.

</p>

<div class="card"

style="max-width:700px;margin:auto;padding:40px;">

<form action="updateRestaurant" method="post">

<input
type="hidden"
name="id"
value="<%=restaurant.getId()%>">

<div class="form-group">

<label>

Restaurant Name

</label>

<input
type="text"
name="name"
class="input-field"
value="<%=restaurant.getName()%>"
required>

</div>

<div class="form-group">

<label>

Location

</label>

<input
type="text"
name="location"
class="input-field"
value="<%=restaurant.getLocation()%>"
required>

</div>

<div class="form-group">

<label>

Cuisine

</label>

<input
type="text"
name="cuisine"
class="input-field"
value="<%=restaurant.getCuisine()%>"
required>

</div>

<div class="form-group">

<label>

Rating

</label>

<input
type="number"
step="0.1"
min="0"
max="5"
name="rating"
class="input-field"
value="<%=restaurant.getRating()%>"
required>

</div>

<div class="form-group">

<label>

Image URL

</label>

<input
type="text"
name="imageUrl"
class="input-field"
value="<%=restaurant.getImageUrl()%>">

</div>

<div style="display:flex;justify-content:center;gap:15px;margin-top:25px;">

<button
type="submit"
class="btn">

💾 Update Restaurant

</button>

<a
href="adminRestaurants"
class="btn btn-secondary">

⬅ Back

</a>

</div>

</form>

</div>

</div>

</section>

<jsp:include page="/includes/footer.jsp"/>

</body>

</html>