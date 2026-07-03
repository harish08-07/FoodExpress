<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Order"%>
<%@ page import="com.swiggy.model.OrderItem"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null || !"ADMIN".equalsIgnoreCase(user.getRole())){
    response.sendRedirect("login.jsp");
    return;
}

Order order=(Order)request.getAttribute("order");

List<OrderItem> orderItems=
(List<OrderItem>)request.getAttribute("orderItems");
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>

View Order

</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section" style="padding-top:120px;">

<div class="container">

<h1 class="section-title">

Order #<%=order.getId()%>

</h1>

<p class="section-subtitle">

Order Details

</p>

<table class="admin-table">

<tr>

<th>Food</th>

<th>Quantity</th>

<th>Price</th>

<th>Total</th>

</tr>

<%

for(OrderItem item:orderItems){

%>

<tr>

<td>

<%=item.getFoodName()%>

</td>

<td>

<%=item.getQuantity()%>

</td>

<td>

₹ <%=item.getPrice()%>

</td>

<td>

₹ <%=item.getPrice()*item.getQuantity()%>

</td>

</tr>

<%

}

%>

</table>

<br>

<div class="card" style="padding:30px;margin-top:40px;">

    <h3>📍 Delivery Address</h3>

    <p style="margin:15px 0 30px;font-size:18px;">
        <%=order.getDeliveryAddress()%>
    </p>

    <h3>💰 Total Amount</h3>

    <p style="font-size:28px;color:#FC8019;font-weight:bold;margin:15px 0 30px;">
        ₹ <%=order.getTotalAmount()%>
    </p>

    <h3>🚚 Update Status</h3>

    <form action="updateOrderStatus" method="post">

        <input
        type="hidden"
        name="id"
        value="<%=order.getId()%>">

        <select
        name="status"
        class="input-field"
        style="max-width:350px;">

            <option value="PLACED"
            <%=order.getStatus().equals("PLACED")?"selected":""%>>
            PLACED
            </option>

            <option value="PREPARING"
            <%=order.getStatus().equals("PREPARING")?"selected":""%>>
            PREPARING
            </option>

            <option value="OUT FOR DELIVERY"
            <%=order.getStatus().equals("OUT FOR DELIVERY")?"selected":""%>>
            OUT FOR DELIVERY
            </option>

            <option value="DELIVERED"
            <%=order.getStatus().equals("DELIVERED")?"selected":""%>>
            DELIVERED
            </option>

        </select>

        <div style="margin-top:25px;display:flex;gap:15px;">

            <button type="submit" class="btn">
                Update Status
            </button>

            <a href="adminOrders" class="btn btn-danger">
                Back
            </a>

        </div>

    </form>

</div>
</div>

</section>

<jsp:include page="/includes/footer.jsp"/>

</body>

</html>