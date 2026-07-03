<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="java.util.List"%>
<%@ page import="com.swiggy.model.Food"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user=(User)session.getAttribute("user");

if(user==null){
    response.sendRedirect("login.jsp");
    return;
}

List<Food> foods=(List<Food>)request.getAttribute("foods");

String keyword=(String)request.getAttribute("keyword");
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Search Results</title>

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<section class="section">

<div class="container">

<h1 class="section-title">

Search Results

</h1>

<p class="section-subtitle">

Showing results for

<b>"<%=keyword%>"</b>

</p>

<%

if(foods!=null && !foods.isEmpty()){

%>

<div class="restaurant-grid">

<%

for(Food food:foods){

%>

<div class="restaurant-card">

<img

src="<%=request.getContextPath()%>/<%=food.getImageUrl()%>"

class="restaurant-image">

<div class="restaurant-content">

<h3>

<%=food.getName()%>

</h3>

<p>

Category :

<%=food.getCategory()%>

</p>

<p>

Price :

₹ <%=food.getPrice()%>

</p>

<form

action="cart"

method="post">

<input

type="hidden"

name="foodId"

value="<%=food.getId()%>">

<button

class="btn"

type="submit">

Add To Cart

</button>

</form>

</div>

</div>

<%

}

%>

</div>

<%

}else{

%>

<div class="empty-cart">

<h2>

No Food Found

</h2>

<p>

No food available for

<b><%=keyword%></b>

</p>

<a

href="home.jsp"

class="btn">

Go Back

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