package com.swiggy.controller;

import java.io.IOException;

import com.swiggy.dao.UserDAO;
import com.swiggy.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email").trim();
        String password = request.getParameter("password").trim();

        UserDAO dao = new UserDAO();

        // Check if email exists
        User user = dao.getUserByEmail(email);

        if (user == null) {

            response.sendRedirect("login.jsp?error=emailNotFound");
            return;

        }

        // Check password
        if (!user.getPassword().equals(password)) {

            response.sendRedirect("login.jsp?error=invalidPassword");
            return;

        }

        // Login Success
        HttpSession session = request.getSession();

        session.setAttribute("user", user);

        if ("ADMIN".equalsIgnoreCase(user.getRole())) {

            response.sendRedirect("adminDashboard");

        } else {

            response.sendRedirect("home.jsp");

        }

    }

}