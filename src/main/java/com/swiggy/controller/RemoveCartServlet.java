package com.swiggy.controller;

import java.io.IOException;

import com.swiggy.dao.CartDAO;
import com.swiggy.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/removeCart")
public class RemoveCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        User user = (User) session.getAttribute("user");

        int cartId = Integer.parseInt(request.getParameter("cartId"));

        CartDAO dao = new CartDAO();
        dao.removeCartItem(cartId, user.getId());

        response.sendRedirect("cart");
    }
}