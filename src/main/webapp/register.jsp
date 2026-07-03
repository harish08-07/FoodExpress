<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>FoodExpress | Register</title>

<link rel="stylesheet" href="css/style.css">
<link rel="stylesheet" href="css/register.css">

</head>

<body>

<main class="login-container">

  
    
    <!-- RIGHT PANEL -->

    <section class="right-panel">

        <div class="login-card card">

            <h2>Create Account</h2>

            <p class="text-center mb-2">
                Sign up and start your FoodExpress journey.
            </p>

            <% if(error != null){ %>

                <% if(error.equals("emailExists")){ %>

                    <div class="error-message">
                        ❌ Email already registered.
                    </div>

                <% } else if(error.equals("passwordMismatch")){ %>

                    <div class="error-message">
                        ❌ Password and Confirm Password do not match.
                    </div>

                <% } else if(error.equals("failed")){ %>

                    <div class="error-message">
                        ❌ Registration Failed. Please try again.
                    </div>

                <% } %>

            <% } %>

            <form action="register" method="post">

                <div class="form-group">

                    <label>Full Name</label>

                    <input
                        type="text"
                        name="name"
                        class="input-field"
                        placeholder="Enter your full name"
                        required>

                </div>

                <div class="form-group">

                    <label>Email Address</label>

                    <input
                        type="email"
                        name="email"
                        class="input-field"
                        placeholder="Enter your email"
                        required>

                </div>

                <div class="form-group">

                    <label>Password</label>

                    <input
                        type="password"
                        name="password"
                        class="input-field"
                        placeholder="Create a password"
                        required>

                </div>

                <div class="form-group">

                    <label>Confirm Password</label>

                    <input
                        type="password"
                        name="confirmPassword"
                        class="input-field"
                        placeholder="Confirm your password"
                        required>

                </div>

                <button
                    type="submit"
                    class="btn btn-primary login-btn">

                    Create Account

                </button>

            </form>

            <div class="register-link">

                <p>

                    Already have an account?

                    <a href="login.jsp">

                        Login Here

                    </a>

                </p>

            </div>

        </div>

    </section>

</main>

</body>

</html>