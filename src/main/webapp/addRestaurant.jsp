<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null || !"ADMIN".equalsIgnoreCase(user.getRole())){
    response.sendRedirect("login.jsp");
    return;
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width,initial-scale=1.0">

<title>Add Restaurant</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section" style="padding-top:120px;">

<div class="form-container">

<h1 class="text-center mb-2">
🍽 Add Restaurant
</h1>

<p class="text-center mb-3">
Create a new restaurant.
</p>

<form action="addRestaurant" method="post">

    <div class="form-group">

        <label>Restaurant Name</label>

        <input
            type="text"
            name="name"
            class="form-control"
            placeholder="Enter restaurant name"
            required>

    </div>

    <div class="form-group">

        <label>Location</label>

        <input
            type="text"
            name="location"
            class="form-control"
            placeholder="Enter location"
            required>

    </div>

    <div class="form-group">

        <label>Cuisine</label>

        <input
            type="text"
            name="cuisine"
            class="form-control"
            placeholder="Eg. South Indian, Chinese"
            required>

    </div>

    <div class="form-group">

        <label>Rating</label>

        <input
            type="number"
            step="0.1"
            min="0"
            max="5"
            name="rating"
            class="form-control"
            placeholder="4.5"
            required>

    </div>

    <div class="form-group">

        <label>Image URL</label>

        <input
            type="text"
            name="imageUrl"
            class="form-control"
            placeholder="images/biryani.jpg">

    </div>

    <div class="form-actions">

        <button
            type="submit"
            class="btn">

            ➕ Add Restaurant

        </button>

        <a
            href="adminRestaurants"
            class="btn btn-danger">

            Cancel

        </a>

    </div>

</form>

</div>

</section>

<jsp:include page="/includes/footer.jsp"/>

</body>

</html>