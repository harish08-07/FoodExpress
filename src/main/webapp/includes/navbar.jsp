<%@ page import="com.swiggy.model.User" %>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>

<%
User navUser = (User)session.getAttribute("user");
%>

<header class="navbar">

    <div class="nav-wrapper">

        <!-- LOGO -->

        <a href="home.jsp" class="nav-logo">

            <span class="logo-icon">

                &#127860;

            </span>

            <span class="logo-text">

                FoodExpress

            </span>

        </a>

        <!-- NAVIGATION -->

        <ul class="nav-links">

            <li>

                <a href="home.jsp">

                    Home

                </a>

            </li>

            <li>

                <a href="restaurants">

                    Restaurants

                </a>

            </li>

            <% if(navUser != null){ %>

                <li>

                    <a href="cart">

                        Cart

                    </a>

                </li>

                <li>

                    <a href="orders">

                        Orders

                    </a>

                </li>

                <% if("ADMIN".equalsIgnoreCase(navUser.getRole())){ %>

                    <li>

                        <a href="adminDashboard">

                            Dashboard

                        </a>

                    </li>

                <% } %>

                <li class="profile-dropdown">

                    <a href="#" class="profile-btn">

                        Hi, <%=navUser.getName()%>

                        <span class="arrow">

                            &#9660;

                        </span>

                    </a>

                    <div class="dropdown-content">

                        <a href="<%=request.getContextPath()%>/profile">

                            👤 My Profile

                        </a>

                        <a href="<%=request.getContextPath()%>/logout">

                            🚪 Logout

                        </a>

                    </div>

                </li>

            <% } else { %>

                <li>

                    <a href="login.jsp">

                        Login

                    </a>

                </li>

                <li>

                    <a href="register.jsp">

                        Register

                    </a>

                </li>

            <% } %>

        </ul>

    </div>

</header>