<%@ page import="java.util.List" %>
<%@ page import="com.swiggy.model.Order" %>

<%
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Orders</title>
</head>
<body>

    <h2>My Orders</h2>

    <a href="restaurants">Order More Food</a>
    <br><br>

    <%
        if (orders != null && !orders.isEmpty()) {
            for (Order o : orders) {
    %>

        <div style="border:1px solid black; padding:10px; margin-bottom:10px; width:400px;">
            <h3>Order ID: <%= o.getId() %></h3>
            <p>Total Amount: Rs. <%= o.getTotalAmount() %></p>
            <p>Address: <%= o.getDeliveryAddress() %></p>
            <p>Status: <%= o.getStatus() %></p>
            <p>Date: <%= o.getOrderDate() %></p>

            <a href="orderDetails?orderId=<%= o.getId() %>">View Details</a>
        </div>

    <%
            }
        } else {
    %>

        <p>No orders found.</p>

    <%
        }
    %>

</body>
</html>