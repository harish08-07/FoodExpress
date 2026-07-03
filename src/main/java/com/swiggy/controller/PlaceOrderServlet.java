package com.swiggy.controller;

import java.io.IOException;

import com.swiggy.dao.OrderDAO;
import com.swiggy.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/placeOrder")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        String deliveryAddress = request.getParameter("deliveryAddress");
        String paymentMethod = request.getParameter("paymentMethod");

        OrderDAO dao = new OrderDAO();

        boolean status = dao.placeOrder(
                user.getId(),
                deliveryAddress,
                paymentMethod);

        if (status) {

        	response.sendRedirect("success.jsp");

        } else {

            response.sendRedirect("cart");

        }
    }
}