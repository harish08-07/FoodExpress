package com.swiggy.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.swiggy.dao.UserDAO;
import com.swiggy.model.User;

@WebServlet("/editProfile")
public class EditProfileServlet extends HttpServlet{

    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException,IOException{

        HttpSession session=request.getSession(false);

        if(session==null || session.getAttribute("user")==null){

            response.sendRedirect("login.jsp");
            return;
        }

        User user=(User)session.getAttribute("user");

        UserDAO dao=new UserDAO();

        request.setAttribute("user",
                dao.getUserById(user.getId()));

        request.getRequestDispatcher("/WEB-INF/editProfile.jsp")
                .forward(request,response);

    }

}