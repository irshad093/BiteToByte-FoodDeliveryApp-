package com.b2b.controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.dao.RestaurantDAO;
import com.b2b.daoimpl.RestaurantDAOImpl;
import com.b2b.models.RestaurantModel;

/**
 * Servlet implementation class HomeServlet
 */
@WebServlet("/homeServlet")
public class HomeServlet extends HttpServlet 
{
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		RestaurantDAO rd = new RestaurantDAOImpl();
		List<RestaurantModel> restaurants = rd.getAllRestaurants();
		
		HttpSession session = req.getSession();
		session.setAttribute("restaurants", restaurants);
		resp.sendRedirect("home.jsp");
	}
}
