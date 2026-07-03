package com.swiggy.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.swiggy.dao.FoodDAO;
import com.swiggy.model.User;

@WebServlet("/toggleFoodStatus")
public class ToggleFoodStatusServlet extends HttpServlet {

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

        int id = Integer.parseInt(request.getParameter("id"));

        FoodDAO dao = new FoodDAO();

        String status = dao.getFoodStatus(id);

        if ("AVAILABLE".equalsIgnoreCase(status)) {
            dao.updateFoodStatus(id, "UNAVAILABLE");
        } else {
            dao.updateFoodStatus(id, "AVAILABLE");
        }

        response.sendRedirect("adminFoods");
    }
}