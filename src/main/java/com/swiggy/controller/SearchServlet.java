package com.swiggy.controller;

import java.io.IOException;
import java.util.List;

import com.swiggy.dao.FoodDAO;
import com.swiggy.model.Food;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/search")
public class SearchServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String keyword = request.getParameter("search");

        if(keyword == null){
            keyword = "";
        }

        keyword = keyword.trim();

        FoodDAO dao = new FoodDAO();

        List<Food> foods = dao.searchFoods(keyword);
        System.out.println("Keyword : " + keyword);
        System.out.println("Foods Found : " + foods.size());

        for(Food f : foods){
            System.out.println(f.getName());
        }

        request.setAttribute("foods", foods);
        request.setAttribute("keyword", keyword);

        request.getRequestDispatcher("/WEB-INF/search.jsp")
               .forward(request, response);

    }

}