package com.swiggy.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.swiggy.dao.OrderDAO;
import com.swiggy.model.User;

@WebServlet("/updateOrderStatus")
public class UpdateOrderStatusServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,HttpServletResponse response)
            throws ServletException,IOException {

        HttpSession session=request.getSession(false);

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

        String status=request.getParameter("status");

        OrderDAO dao=new OrderDAO();

        dao.updateOrderStatus(orderId,status);

        response.sendRedirect("adminOrders");
    }
}