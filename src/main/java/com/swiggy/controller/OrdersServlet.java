package com.swiggy.controller;

import java.io.IOException;
import java.util.List;

import com.swiggy.dao.OrderDAO;
import com.swiggy.model.Order;
import com.swiggy.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/orders")
public class OrdersServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        OrderDAO dao = new OrderDAO();
        List<Order> orders = dao.getOrdersByUser(user.getId());

        request.setAttribute("orders", orders);

        request.getRequestDispatcher("/orders.jsp").forward(request, response);
    }
}