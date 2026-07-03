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

List<Restaurant> restaurants=
(List<Restaurant>)request.getAttribute("restaurants");
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width,initial-scale=1.0">

<title>

Add Food

</title>

<link rel="stylesheet"
href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section" style="padding-top:120px;">

<div class="form-container">

<h1 class="text-center mb-2">

🍔 Add Food Item

</h1>

<p class="text-center mb-3">

Create a new food item.

</p>

<form action="addFood" method="post">

    <div class="form-group">
        <label>Restaurant</label>

        <select name="restaurantId" class="form-control" required>

            <%
            if(restaurants!=null){
                for(Restaurant restaurant:restaurants){
            %>

            <option value="<%=restaurant.getId()%>">
                <%=restaurant.getName()%>
            </option>

            <%
                }
            }
            %>

        </select>
    </div>


    <div class="form-group">
        <label>Food Name</label>

        <input
            type="text"
            name="name"
            class="form-control"
            placeholder="Enter food name"
            required>
    </div>


    <div class="form-group">
        <label>Price</label>

        <input
            type="number"
            step="0.01"
            name="price"
            class="form-control"
            placeholder="Enter price"
            required>
    </div>


    <div class="form-group">
        <label>Category</label>

        <input
            type="text"
            name="category"
            class="form-control"
            placeholder="Eg. Biryani, Pizza"
            required>
    </div>


    <div class="form-group">

        <label>Food Type</label>

        <div class="radio-group">

            <label>
                <input
                    type="radio"
                    name="isVeg"
                    value="true"
                    checked>

                🥗 Veg
            </label>

            <label>
                <input
                    type="radio"
                    name="isVeg"
                    value="false">

                🍗 Non Veg
            </label>

        </div>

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

            ➕ Add Food

        </button>

        <a
            href="adminFoods"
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