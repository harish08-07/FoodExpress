<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Order"%>
<%@ page import="com.swiggy.model.OrderItem"%>
<%@ page import="com.swiggy.dao.OrderDAO"%>
<%@ page import="com.swiggy.model.User"%>
<%
User user=(User)session.getAttribute("user");
if(user==null){response.sendRedirect("login.jsp");return;}
List<Order> orders=(List<Order>)request.getAttribute("orders");
OrderDAO dao=new OrderDAO();
%>
<!DOCTYPE html><html><head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>My Orders</title>
<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/style.css">
</head><body>
<jsp:include page="/includes/navbar.jsp"/>
<section class="section"><div class="container">
<h1 class="section-title">📦 My Orders</h1>
<p class="section-subtitle">Track all your orders.</p>
<% if(orders!=null&&!orders.isEmpty()){ for(Order order:orders){ List<OrderItem> items=dao.getOrderItemsByOrderId(order.getId()); %>
<div class="order-card">
<div class="order-header"><h2>Order #<%=order.getId()%></h2><span class="status"><%=order.getStatus()%></span></div>
<p><b>Date:</b> <%=order.getOrderDate()%></p>
<p><b>Address:</b> <%=order.getDeliveryAddress()%></p>
<table class="order-table">
<tr><th>Food</th><th>Qty</th><th>Price</th><th>Total</th></tr>
<% for(OrderItem item:items){ double t=item.getPrice()*item.getQuantity(); %>
<tr><td><%=item.getFoodName()%></td><td><%=item.getQuantity()%></td><td>₹ <%=item.getPrice()%></td><td>₹ <%=t%></td></tr>
<% } %>
</table>
<div class="order-total">Grand Total: ₹ <%=order.getTotalAmount()%></div>
</div>
<% }} else { %>
<div class="empty-order"><h2>No Orders Yet</h2><a class="btn" href="restaurants">Browse Restaurants</a></div>
<% } %>
</div></section>
<jsp:include page="/includes/footer.jsp"/>
</body></html>