<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Order"%>
<%@ page import="com.swiggy.model.OrderItem"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user = (User) session.getAttribute("user");

if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
    response.sendRedirect("login.jsp");
    return;
}

Order order = (Order) request.getAttribute("order");
List<OrderItem> orderItems = (List<OrderItem>) request.getAttribute("orderItems");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Details</title>
</head>

<body>

<h2>Order Details</h2>

<table border="1" cellpadding="10" cellspacing="0">

<tr>
    <td><b>Order ID</b></td>
    <td><%= order.getId() %></td>
</tr>

<tr>
    <td><b>User ID</b></td>
    <td><%= order.getUserId() %></td>
</tr>

<tr>
    <td><b>Delivery Address</b></td>
    <td><%= order.getDeliveryAddress() %></td>
</tr>

<tr>
    <td><b>Total Amount</b></td>
    <td>Rs. <%= order.getTotalAmount() %></td>
</tr>

<tr>
    <td><b>Status</b></td>
    <td><%= order.getStatus() %></td>
</tr>

<tr>
    <td><b>Order Date</b></td>
    <td><%= order.getOrderDate() %></td>
</tr>

</table>

<br>

<h3>Ordered Items</h3>

<table border="1" cellpadding="10" cellspacing="0">

<tr>
    <th>Food Name</th>
    <th>Quantity</th>
    <th>Price</th>
    <th>Total</th>
</tr>

<%
if(orderItems != null){

    for(OrderItem item : orderItems){
%>

<tr>

<td><%= item.getFoodName() %></td>

<td><%= item.getQuantity() %></td>

<td>Rs. <%= item.getPrice() %></td>

<td>Rs. <%= item.getPrice() * item.getQuantity() %></td>

</tr>

<%
    }
}
%>

</table>

<br><br>

<form action="updateOrderStatus" method="post">

<input type="hidden" name="id" value="<%= order.getId() %>">

<label><b>Update Status</b></label>

<br><br>

<select name="status">

<option value="PLACED" <%= "PLACED".equals(order.getStatus()) ? "selected" : "" %>>PLACED</option>

<option value="ACCEPTED" <%= "ACCEPTED".equals(order.getStatus()) ? "selected" : "" %>>ACCEPTED</option>

<option value="PREPARING" <%= "PREPARING".equals(order.getStatus()) ? "selected" : "" %>>PREPARING</option>

<option value="OUT_FOR_DELIVERY" <%= "OUT_FOR_DELIVERY".equals(order.getStatus()) ? "selected" : "" %>>OUT FOR DELIVERY</option>

<option value="DELIVERED" <%= "DELIVERED".equals(order.getStatus()) ? "selected" : "" %>>DELIVERED</option>

</select>

<br><br>

<input type="submit" value="Update Status">

</form>

<br><br>

<a href="adminOrders">Back</a>

</body>
</html>