<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Food"%>
<%@ page import="com.swiggy.model.Restaurant"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null || !"ADMIN".equalsIgnoreCase(user.getRole())){
    response.sendRedirect("login.jsp");
    return;
}

Food food=(Food)request.getAttribute("food");
List<Restaurant> restaurants=
(List<Restaurant>)request.getAttribute("restaurants");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>

FoodExpress | Edit Food

</title>

<link rel="stylesheet"
href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<h1 class="section-title">

✏️ Edit Food Item

</h1>

<p class="section-subtitle">

Update food details.

</p>

<div class="card"

style="max-width:700px;margin:auto;padding:40px;">

<form action="updateFood" method="post">

<input
type="hidden"
name="id"
value="<%=food.getId()%>">

<div class="form-group">

<label>

Restaurant

</label>

<select
name="restaurantId"
class="input-field"
required>

<%
for(Restaurant r : restaurants){
%>

<option
value="<%=r.getId()%>"
<%=r.getId()==food.getRestaurantId()?"selected":""%>>

<%=r.getName()%>

</option>

<%
}
%>

</select>

</div>

<div class="form-group">

<label>

Food Name

</label>

<input
type="text"
name="name"
class="input-field"
value="<%=food.getName()%>"
required>

</div>

<div class="form-group">

<label>

Price

</label>

<input
type="number"
step="0.01"
name="price"
class="input-field"
value="<%=food.getPrice()%>"
required>

</div>

<div class="form-group">

<label>

Category

</label>

<input
type="text"
name="category"
class="input-field"
value="<%=food.getCategory()%>"
required>

</div>

<div class="form-group">

<label>

Food Type

</label>

<br><br>

<label>

<input
type="radio"
name="isVeg"
value="true"
<%=food.isVeg()?"checked":""%>>

🥗 Veg

</label>

&nbsp;&nbsp;&nbsp;

<label>

<input
type="radio"
name="isVeg"
value="false"
<%=!food.isVeg()?"checked":""%>>

🍗 Non Veg

</label>

</div>

<div class="form-group">

<label>

Image URL

</label>

<input
type="text"
name="imageUrl"
class="input-field"
value="<%=food.getImageUrl()%>">

</div>

<div style="display:flex;justify-content:center;gap:15px;margin-top:25px;">

<button
type="submit"
class="btn">

💾 Update Food

</button>

<a
href="adminFoods"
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