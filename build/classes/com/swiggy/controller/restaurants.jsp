<%@ page import="java.util.List" %>
<%@ page import="com.swiggy.model.Restaurant" %>

<%
    List<Restaurant> restaurants = (List<Restaurant>) request.getAttribute("restaurants");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Restaurants</title>
</head>
<body>

    <h2>Available Restaurants</h2>

    <a href="home.jsp">Back to Home</a>
    <br><br>

    <%
        if (restaurants != null && !restaurants.isEmpty()) {
            for (Restaurant r : restaurants) {
    %>

        <div style="border:1px solid black; padding:10px; margin-bottom:10px; width:350px;">
            <h3><%= r.getName() %></h3>
            <p>Location: <%= r.getLocation() %></p>
            <p>Cuisine: <%= r.getCuisine() %></p>
            <p>Rating: <%= r.getRating() %></p>

            <a href="menu?restaurantId=<%= r.getId() %>">View Menu</a>
        </div>

    <%
            }
        } else {
    %>

        <p>No restaurants found.</p>

    <%
        }
    %>

</body>
</html>