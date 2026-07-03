<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user = (User)request.getAttribute("user");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Profile</title>

<link rel="stylesheet" href="<%=request.getContextPath()%>/css/style.css">

<style>

.profile-container{
    width:1100px;
    max-width:95%;
    margin:40px auto;
    display:flex;
    gap:30px;
}

.profile-left{
    width:300px;
    background:#fff;
    border-radius:15px;
    box-shadow:0 5px 20px rgba(0,0,0,.08);
    padding:30px;
    text-align:center;
}

.profile-avatar{
    width:120px;
    height:120px;
    border-radius:50%;
    background:#FC8019;
    color:#fff;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:55px;
    margin:auto;
}

.profile-left h2{
    margin-top:20px;
}

.role{
    display:inline-block;
    margin-top:10px;
    background:#FFE8D2;
    color:#FC8019;
    padding:6px 18px;
    border-radius:20px;
    font-weight:bold;
}

.profile-right{
    flex:1;
    background:#fff;
    border-radius:15px;
    box-shadow:0 5px 20px rgba(0,0,0,.08);
    padding:35px;
}

.profile-right h1{
    color:#FC8019;
    margin-bottom:30px;
}

.info-box{
    background:#fafafa;
    border-radius:12px;
    padding:18px;
    margin-bottom:20px;
}

.info-box label{
    display:block;
    color:#888;
    font-size:14px;
}

.info-box p{
    margin-top:8px;
    font-size:18px;
    font-weight:600;
}

.action-buttons{
    margin-top:40px;
    display:flex;
    gap:15px;
}

.action-buttons a{
    text-decoration:none;
    padding:14px 25px;
    border-radius:8px;
    font-weight:bold;
    color:white;
}

.edit-btn{
    background:#FC8019;
}

.order-btn{
    background:#2196F3;
}

.logout-btn{
    background:#f44336;
}

</style>

</head>

<body>

<jsp:include page="/includes/navbar.jsp"/>

<div class="profile-container">

    <div class="profile-left">

        <div class="profile-avatar">
            👤
        </div>

        <h2><%=user.getName()%></h2>

        <span class="role">
            <%=user.getRole()%>
        </span>

    </div>

    <div class="profile-right">

        <h1>My Profile</h1>

        <div class="info-box">
            <label>Name</label>
            <p><%=user.getName()%></p>
        </div>

        <div class="info-box">
            <label>Email</label>
            <p><%=user.getEmail()%></p>
        </div>

        <div class="info-box">
            <label>Role</label>
            <p><%=user.getRole()%></p>
        </div>

        <div class="action-buttons">

            <a href="editProfile" class="edit-btn">
                Edit Profile
            </a>

            <a href="orders" class="order-btn">
                My Orders
            </a>

            <a href="logout" class="logout-btn">
                Logout
            </a>

        </div>

    </div>

</div>

<jsp:include page="/includes/footer.jsp"/>

</body>

</html>