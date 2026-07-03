<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Order"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null || !"ADMIN".equalsIgnoreCase(user.getRole())){
    response.sendRedirect("login.jsp");
    return;
}

List<Order> orders=(List<Order>)request.getAttribute("orders");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<title>FoodExpress | Order Management</title>

<link rel="stylesheet"
href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<h1 class="section-title">

📦 Order Management

</h1>

<p class="section-subtitle">

Manage all customer orders.

</p>

<div class="table-container">

<table class="admin-table">

<thead>

<tr>

<th>Order ID</th>

<th>User</th>

<th>Total Amount</th>

<th>Delivery Address</th>

<th>Status</th>

<th>Order Date</th>

<th>Action</th>

</tr>

</thead>

<tbody>

<%

if(orders!=null && !orders.isEmpty()){

for(Order order : orders){

%>

<tr>

<td>

<strong>#<%=order.getId()%></strong>

</td>

<td>

👤 User <%=order.getUserId()%>

</td>

<td>

₹ <%=String.format("%.2f",order.getTotalAmount())%>

</td>

<td>

<%=order.getDeliveryAddress()%>

</td>

<td>

<span class="status-badge">

<%=order.getStatus()%>

</span>

</td>

<td>

<%=order.getOrderDate()%>

</td>

<td>

<a
href="viewOrder?id=<%=order.getId()%>"
class="btn btn-small">

👁 View

</a>

</td>

</tr>

<%

}

}else{

%>

<tr>

<td colspan="7" style="text-align:center;padding:30px;">

No Orders Found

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