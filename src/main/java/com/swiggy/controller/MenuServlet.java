package com.swiggy.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.swiggy.dao.FoodDAO;
import com.swiggy.dao.RestaurantDAO;
import com.swiggy.model.Food;
import com.swiggy.model.Restaurant;
import com.swiggy.model.User;

@WebServlet("/menu")
public class MenuServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session==null){
            response.sendRedirect("login.jsp");
            return;
        }

        User user=(User)session.getAttribute("user");

        if(user==null){
            response.sendRedirect("login.jsp");
            return;
        }

        int restaurantId=
                Integer.parseInt(request.getParameter("restaurantId"));

        RestaurantDAO restaurantDAO=
                new RestaurantDAO();

        FoodDAO foodDAO=
                new FoodDAO();

        Restaurant restaurant=
                restaurantDAO.getRestaurantById(restaurantId);

        List<Food> foods=
                foodDAO.getFoodsByRestaurant(restaurantId);

        request.setAttribute("restaurant",restaurant);
        request.setAttribute("foods",foods);

        request.getRequestDispatcher("/WEB-INF/menu.jsp")
               .forward(request,response);

    }

}