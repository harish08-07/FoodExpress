package com.swiggy.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.swiggy.dao.RestaurantDAO;
import com.swiggy.model.Restaurant;

@WebServlet("/addRestaurant")
public class AddRestaurantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String location = request.getParameter("location");
        String cuisine = request.getParameter("cuisine");
        double rating = Double.parseDouble(request.getParameter("rating"));
        String imageUrl = request.getParameter("imageUrl");

        Restaurant restaurant = new Restaurant();

        restaurant.setName(name);
        restaurant.setLocation(location);
        restaurant.setCuisine(cuisine);
        restaurant.setRating(rating);
        restaurant.setImageUrl(imageUrl);

        RestaurantDAO dao = new RestaurantDAO();

        boolean status = dao.addRestaurant(restaurant);

        if(status) {
            response.sendRedirect("adminDashboard");
        }
        else {
            response.getWriter().println("Restaurant Not Added");
        }
    }
}