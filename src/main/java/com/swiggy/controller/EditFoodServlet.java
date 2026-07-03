package com.swiggy.controller;

import java.io.IOException;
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

@WebServlet("/editFood")
public class EditFoodServlet extends HttpServlet {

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

        FoodDAO foodDAO = new FoodDAO();
        RestaurantDAO restaurantDAO = new RestaurantDAO();

        Food food = foodDAO.getFoodById(id);
        List<Restaurant> restaurants = restaurantDAO.getAllRestaurants();

        request.setAttribute("food", food);
        request.setAttribute("restaurants", restaurants);

        request.getRequestDispatcher("editFood.jsp").forward(request, response);
    }
}