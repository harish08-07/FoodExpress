<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Cart"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null){
    response.sendRedirect("login.jsp");
    return;
}

List<Cart> cartItems=(List<Cart>)request.getAttribute("cartItems");

double grandTotal=0;
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodExpress | My Cart</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/base.css">
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/navbar.css">
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/buttons.css">
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/forms.css">
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/cart.css">
<link rel="stylesheet" href="<%=request.getContextPath()%>/css/footer.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="cart-page">

<div class="container">

<h1 class="page-title">🛒 My Cart</h1>

<p class="page-subtitle">
Review your delicious order before checkout.
</p>

<% if(cartItems!=null && !cartItems.isEmpty()){ %>

<div class="cart-layout">

<div class="cart-items">

<%
for(Cart cart:cartItems){

double itemTotal=cart.getPrice()*cart.getQuantity();

grandTotal+=itemTotal;
%>

<div class="cart-card">

<img
class="food-image"
src="https://loremflickr.com/300/300/food?lock=<%=cart.getId()%>"
alt="<%=cart.getFoodName()%>">

<div class="cart-info">

<h3><%=cart.getFoodName()%></h3>

<p class="price">

₹ <%=cart.getPrice()%>

</p>

<div class="quantity-box">

<a class="qty-btn"
href="cart?action=decrease&cartId=<%=cart.getId()%>">

-

</a>

<span class="qty">

<%=cart.getQuantity()%>

</span>

<a class="qty-btn"
href="cart?action=increase&cartId=<%=cart.getId()%>">

+

</a>

</div>

<p class="subtotal">

Subtotal :

<strong>

₹ <%=itemTotal%>

</strong>

</p>

<a class="btn btn-danger"

href="removeCart?cartId=<%=cart.getId()%>">

Remove

</a>

</div>

</div>

<%
}
%>

</div>

<div class="summary-card">

<h2>

Order Summary

</h2>

<div class="summary-row">

<span>Total</span>

<strong>

₹ <%=grandTotal%>

</strong>

</div>

<form action="payment.jsp" method="post">

    <label>
        Delivery Address
    </label>

    <textarea
        class="form-control"
        name="deliveryAddress"
        rows="5"
        required
        placeholder="Enter your delivery address"></textarea>

    <input
        type="hidden"
        name="totalAmount"
        value="<%=grandTotal%>">

    <button
        class="btn checkout-btn"
        type="submit">

        💳 Proceed To Payment

    </button>

</form>

</div>

</div>

<%
}else{
%>

<div class="empty-cart">

<h2>

Your Cart is Empty

</h2>

<p>

Add delicious food from your favourite restaurants.

</p>

<a class="btn"

href="restaurants">

Browse Restaurants

</a>

</div>

<%
}
%>

</div>

</section>

<jsp:include page="/includes/footer.jsp"/>

</body>

</html>