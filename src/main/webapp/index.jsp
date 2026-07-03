<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page import="com.swiggy.model.User"%>

<%
User user = (User) session.getAttribute("user");

if(user == null){
    response.sendRedirect("login.jsp");
}
else{
    response.sendRedirect("home.jsp");
}
%>