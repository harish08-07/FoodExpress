package com.swiggy.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.swiggy.dao.OrderDAO;
import com.swiggy.model.Order;
import com.swiggy.model.OrderItem;
import com.swiggy.model.User;

@WebServlet("/viewOrder")
public class ViewOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session==null){
            response.sendRedirect("login.jsp");
            return;
        }

        User user=(User)session.getAttribute("user");

        if(user==null || !"ADMIN".equalsIgnoreCase(user.getRole())){
            response.sendRedirect("login.jsp");
            return;
        }

        int orderId=Integer.parseInt(request.getParameter("id"));

        OrderDAO dao=new OrderDAO();

        Order order=dao.getOrderById(orderId);

        List<OrderItem> orderItems=dao.getOrderItemsByOrderId(orderId);

        request.setAttribute("order",order);
        request.setAttribute("orderItems",orderItems);

        request.getRequestDispatcher("viewOrder.jsp").forward(request,response);
    }
}