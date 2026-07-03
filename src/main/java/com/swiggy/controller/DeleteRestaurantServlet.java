package com.swiggy.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.swiggy.dao.RestaurantDAO;
import com.swiggy.model.User;

@WebServlet("/deleteRestaurant")
public class DeleteRestaurantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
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

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            System.out.println("Restaurant ID Received : " + id);

            RestaurantDAO dao = new RestaurantDAO();

            boolean status = dao.deleteRestaurant(id);

            System.out.println("Delete Status : " + status);

            if (status) {
                System.out.println("Restaurant Deleted Successfully");
            } else {
                System.out.println("Restaurant Not Deleted");
            }

            response.sendRedirect("adminRestaurants");

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error : " + e.getMessage());
        }
    }
}