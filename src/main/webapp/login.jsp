<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String error = request.getParameter("error");
String success = request.getParameter("success");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodExpress | Login</title>

<link rel="stylesheet" href="css/style.css">
<link rel="stylesheet" href="css/login.css">

</head>

<body>

<div class="login-container">

    <div class="login-card">

        <!-- ==========================
                LOGO
        =========================== -->
<div class="login-brand">

    <div class="logo">

        <span class="logo-icon">&#127860;</span>

        <span class="logo-text">FoodExpress</span>

    </div>

</div>

        <!-- ==========================
                TITLE
        =========================== -->

        <h2>

            Welcome Back

        </h2>

        <p class="login-subtitle">

            Login to continue ordering your favourite meals.

        </p>

        <!-- ==========================
                SUCCESS MESSAGE
        =========================== -->

        <%
        if(success != null){
        %>

        <div class="success-message">

            &#9989; Account Created Successfully. Please Login.

        </div>

        <%
        }
        %>

        <!-- ==========================
                ERROR MESSAGE
        =========================== -->

        <%
        if(error != null){

            if(error.equals("emailNotFound")){
        %>

        <div class="error-message">

            &#10060; Email not registered.

        </div>

        <%
            }
            else if(error.equals("invalidPassword")){
        %>

        <div class="error-message">

            &#10060; Invalid Password.

        </div>

        <%
            }
        }
        %>

        <!-- ==========================
                LOGIN FORM
        =========================== -->

        <form action="login" method="post">

            <div class="form-group">

                <label>

                    &#128231; Email Address

                </label>

                <input
                type="email"
                name="email"
                class="input-field"
                placeholder="Enter your email"
                required>

            </div>

            <div class="form-group">

                <label>

                    &#128274; Password

                </label>

                <input
                type="password"
                name="password"
                class="input-field"
                placeholder="Enter your password"
                required>

            </div>

            <button
            type="submit"
            class="login-btn">

                &#128640; Login

            </button>

        </form>

        <!-- ==========================
                DIVIDER
        =========================== -->

        <div class="divider">

            <span>OR</span>

        </div>

        <!-- ==========================
                REGISTER
        =========================== -->

        <div class="register-link">

            Don't have an account?

            <br><br>

            <a href="register.jsp">

                &#10024; Create Account

            </a>

        </div>

    </div>

</div>

</body>

</html>