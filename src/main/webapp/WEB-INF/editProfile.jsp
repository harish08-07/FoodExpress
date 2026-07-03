<%@ page contentType="text/html;charset=UTF-8"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user = (User)request.getAttribute("user");
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Edit Profile</title>

<link rel="stylesheet"
href="<%=request.getContextPath()%>/css/style.css">

<style>

.edit-box{

width:550px;

margin:50px auto;

background:#fff;

padding:35px;

border-radius:15px;

box-shadow:0 5px 20px rgba(0,0,0,.1);

}

.edit-box h1{

text-align:center;

color:#FC8019;

margin-bottom:30px;

}

.form-group{

margin-bottom:20px;

}

.form-group label{

display:block;

font-weight:bold;

margin-bottom:8px;

}

.form-group input{

width:100%;

padding:12px;

border:1px solid #ddd;

border-radius:8px;

font-size:16px;

}

.save-btn{

width:100%;

padding:14px;

background:#FC8019;

color:#fff;

border:none;

border-radius:8px;

font-size:17px;

font-weight:bold;

cursor:pointer;

}

.save-btn:hover{

background:#e56f0d;

}

</style>

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<div class="edit-box">

<h1>Edit Profile</h1>

<form action="<%=request.getContextPath()%>/updateProfile" method="post">

<div class="form-group">

<label>Name</label>

<input
type="text"
name="name"
value="<%=user.getName()%>"
required>

</div>

<div class="form-group">

<label>Email</label>

<input
type="email"
name="email"
value="<%=user.getEmail()%>"
required>

</div>

<div class="form-group">

<label>Password</label>

<input
type="password"
name="password"
value="<%=user.getPassword()%>"
required>

</div>

<button class="save-btn">

Update Profile

</button>

</form>

</div>

<jsp:include page="/includes/footer.jsp"/>

</body>

</html>