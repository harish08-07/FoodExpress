package com.swiggy.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.swiggy.dao.UserDAO;
import com.swiggy.model.User;

@WebServlet("/updateProfile")
public class UpdateProfileServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if(session == null || session.getAttribute("user") == null){

            response.sendRedirect("login.jsp");
            return;
        }

        User sessionUser = (User)session.getAttribute("user");

        User user = new User();

        user.setId(sessionUser.getId());
        user.setName(request.getParameter("name"));
        user.setEmail(request.getParameter("email"));
        user.setPassword(request.getParameter("password"));
        user.setRole(sessionUser.getRole());

        UserDAO dao = new UserDAO();

        if(dao.updateUser(user)){

            session.setAttribute("user", user);

            response.sendRedirect("profile");

        }else{

            response.sendRedirect("editProfile");
        }
    }
}