<%@ page import="java.util.List" %>
<%@ page import="com.swiggy.model.OrderItem" %>

<%
    List<OrderItem> orderItems = (List<OrderItem>) request.getAttribute("orderItems");
    Integer orderId = (Integer) request.getAttribute("orderId");
    double total = 0;
%>

<!DOCTYPE html>
<html>
<head>
    <title>Order Details</title>
</head>
<body>

    <h2>Order Details</h2>

    <h3>Order ID: <%= orderId %></h3>

    <a href="orders">Back to My Orders</a>
    <br><br>

    <%
        if (orderItems != null && !orderItems.isEmpty()) {
            for (OrderItem item : orderItems) {
                double itemTotal = item.getPrice() * item.getQuantity();
                total += itemTotal;
    %>

        <div style="border:1px solid black; padding:10px; margin-bottom:10px; width:400px;">
            <h3><%= item.getFoodName() %></h3>
            <p>Price: Rs. <%= item.getPrice() %></p>
            <p>Quantity: <%= item.getQuantity() %></p>
            <p>Total: Rs. <%= itemTotal %></p>
        </div>

    <%
            }
    %>

        <h3>Grand Total: Rs. <%= total %></h3>

    <%
        } else {
    %>

        <p>No items found for this order.</p>

    <%
        }
    %>

</body>
</html>