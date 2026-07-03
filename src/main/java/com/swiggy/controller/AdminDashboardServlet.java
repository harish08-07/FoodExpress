package com.swiggy.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.swiggy.dao.DashboardDAO;
import com.swiggy.model.User;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        if (user == null || !"ADMIN".equalsIgnoreCase(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        DashboardDAO dao = new DashboardDAO();

        request.setAttribute("totalUsers", dao.getTotalUsers());
        request.setAttribute("totalRestaurants", dao.getTotalRestaurants());
        request.setAttribute("totalFoods", dao.getTotalFoods());
        request.setAttribute("totalOrders", dao.getTotalOrders());
        request.setAttribute("totalRevenue", dao.getTotalRevenue());

        request.getRequestDispatcher("adminDashboard.jsp").forward(request, response);
    }
}