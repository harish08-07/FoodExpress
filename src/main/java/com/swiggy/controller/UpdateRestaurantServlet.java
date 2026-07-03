package com.swiggy.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.swiggy.dao.RestaurantDAO;
import com.swiggy.model.Restaurant;
import com.swiggy.model.User;

@WebServlet("/updateRestaurant")
public class UpdateRestaurantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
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

        Restaurant restaurant = new Restaurant();

        restaurant.setId(Integer.parseInt(request.getParameter("id")));
        restaurant.setName(request.getParameter("name"));
        restaurant.setLocation(request.getParameter("location"));
        restaurant.setCuisine(request.getParameter("cuisine"));
        restaurant.setRating(Double.parseDouble(request.getParameter("rating")));
        restaurant.setImageUrl(request.getParameter("imageUrl"));

        RestaurantDAO dao = new RestaurantDAO();

        boolean status = dao.updateRestaurant(restaurant);

        if (status) {
            response.sendRedirect("adminRestaurants");
        } else {
            response.getWriter().println("Restaurant Update Failed");
        }
    }
}