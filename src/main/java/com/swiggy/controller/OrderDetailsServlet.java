package com.swiggy.controller;

import java.io.IOException;
import java.util.List;

import com.swiggy.dao.OrderDAO;
import com.swiggy.model.OrderItem;
import com.swiggy.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/orderDetails")
public class OrderDetailsServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int orderId = Integer.parseInt(request.getParameter("orderId"));

        OrderDAO dao = new OrderDAO();
        List<OrderItem> orderItems = dao.getOrderItemsByOrderId(orderId);

        request.setAttribute("orderItems", orderItems);
        request.setAttribute("orderId", orderId);

        request.getRequestDispatcher("/WEB-INF/orderDetails.jsp").forward(request, response);
    }
}