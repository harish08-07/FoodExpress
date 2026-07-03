package com.swiggy.controller;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.swiggy.dao.FoodDAO;
import com.swiggy.dao.RestaurantDAO;
import com.swiggy.model.Food;
import com.swiggy.model.Restaurant;
import com.swiggy.model.User;

@WebServlet("/adminFoods")
public class ViewFoodsServlet extends HttpServlet {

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

        RestaurantDAO restaurantDAO = new RestaurantDAO();
        FoodDAO foodDAO = new FoodDAO();

        List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();
        List<Food> allFoods = new ArrayList<>();

        for (Restaurant restaurant : restaurants) {
            allFoods.addAll(foodDAO.getFoodsByRestaurant(restaurant.getId()));
        }

        request.setAttribute("foods", allFoods);
        request.setAttribute("restaurants", restaurants);

        request.getRequestDispatcher("adminFoods.jsp").forward(request, response);
    }
}