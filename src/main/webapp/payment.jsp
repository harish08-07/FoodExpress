<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String deliveryAddress = request.getParameter("deliveryAddress");
String totalAmount = request.getParameter("totalAmount");

if(deliveryAddress == null){
    deliveryAddress = "";
}

if(totalAmount == null){
    totalAmount = "0";
}
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodExpress | Payment</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<div class="card" style="max-width:700px;margin:auto;padding:35px;">

<h1 style="text-align:center;">

💳 Select Payment Method

</h1>

<br>

<form action="placeOrder" method="post">

<input
type="hidden"
name="deliveryAddress"
value="<%=deliveryAddress%>">

<input
type="hidden"
name="totalAmount"
value="<%=totalAmount%>">

<h3>Choose Payment</h3>

<br>

<label>

<input
type="radio"
name="paymentMethod"
value="Cash On Delivery"
checked>

💵 Cash On Delivery

</label>

<br><br>

<label>

<input
type="radio"
name="paymentMethod"
value="UPI">

📱 UPI

</label>

<br><br>

<label>

<input
type="radio"
name="paymentMethod"
value="Credit Card">

💳 Credit Card

</label>

<br><br>

<label>

<input
type="radio"
name="paymentMethod"
value="Debit Card">

💳 Debit Card

</label>

<br><br>

<hr>

<br>

<h3>

📍 Delivery Address

</h3>

<p>

<%=deliveryAddress%>

</p>

<br>

<h2>

Total Amount :
₹ <%=totalAmount%>

</h2>

<br>

<button
class="btn btn-block"
type="submit">

✅ Confirm Order

</button>

</form>

</div>

</div>

</section>

<jsp:include page="/includes/footer.jsp"/>

</body>

</html>