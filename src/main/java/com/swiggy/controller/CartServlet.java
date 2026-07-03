package com.swiggy.controller;

import java.io.IOException;
import java.util.List;

import com.swiggy.dao.CartDAO;
import com.swiggy.model.Cart;
import com.swiggy.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session==null || session.getAttribute("user")==null){
            response.sendRedirect("login.jsp");
            return;
        }

        User user=(User)session.getAttribute("user");

        CartDAO dao=new CartDAO();

        // -------- Quantity Update --------

        String action=request.getParameter("action");
        String cartId=request.getParameter("cartId");

        if(action!=null && cartId!=null){

            int id=Integer.parseInt(cartId);

            if(action.equals("increase")){
                dao.increaseQuantity(id);
            }

            else if(action.equals("decrease")){
                dao.decreaseQuantity(id);
            }

        }

        // -------- View Cart --------

        List<Cart> cartItems=dao.getCartItems(user.getId());

        request.setAttribute("cartItems",cartItems);

        request.getRequestDispatcher("/WEB-INF/cart.jsp")
               .forward(request,response);

    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session=request.getSession(false);

        if(session==null || session.getAttribute("user")==null){
            response.sendRedirect("login.jsp");
            return;
        }

        User user=(User)session.getAttribute("user");

        int foodId=Integer.parseInt(request.getParameter("foodId"));

        CartDAO dao=new CartDAO();

        dao.addToCart(user.getId(),foodId);

        response.sendRedirect("cart");

    }

}