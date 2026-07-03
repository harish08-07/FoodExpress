package com.swiggy.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.swiggy.dao.FoodDAO;
import com.swiggy.dao.RestaurantDAO;
import com.swiggy.model.Food;
import com.swiggy.model.User;

@WebServlet("/addFood")
public class AddFoodServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    // =========================
    // Load Add Food Page
    // =========================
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

        request.setAttribute("restaurants", restaurantDAO.getAllRestaurants());

        request.getRequestDispatcher("addFood.jsp").forward(request, response);
    }

    // =========================
    // Add Food
    // =========================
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

        Food food = new Food();

        food.setRestaurantId(Integer.parseInt(request.getParameter("restaurantId")));
        food.setName(request.getParameter("name"));
        food.setPrice(Double.parseDouble(request.getParameter("price")));
        food.setCategory(request.getParameter("category"));
        food.setVeg(Boolean.parseBoolean(request.getParameter("isVeg")));
        food.setImageUrl(request.getParameter("imageUrl"));

        FoodDAO dao = new FoodDAO();

        boolean status = dao.addFood(food);

        System.out.println("Food Added Status = " + status);

        if (status) {
            response.sendRedirect("adminFoods");
        } else {
            response.getWriter().println("Food Item Not Added!");
        }
    }
}