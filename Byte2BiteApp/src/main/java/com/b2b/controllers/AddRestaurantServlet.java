package com.b2b.controllers;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.dao.RestaurantDAO;
import com.b2b.daoimpl.RestaurantDAOImpl;
import com.b2b.models.AdminModel;
import com.b2b.models.RestaurantModel;

/**
 * Servlet implementation class AddRestaurantServlet
 */
@WebServlet("/addRestaurantServlet")
public class AddRestaurantServlet extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		HttpSession session=req.getSession();
		AdminModel admin = (AdminModel) session.getAttribute("admin");
		
		String restaurantName = req.getParameter("restaurantName");
		int deliveryTime = Integer.parseInt(req.getParameter("deliveryTime"));
		String cuisineType = req.getParameter("cuisineType");
		String address = req.getParameter("address");
		int adminId = admin.getAdmin_id();
		double ratings = Double.parseDouble(req.getParameter("ratings"));
		String restaurantImage = req.getParameter("imgPath");
		
		RestaurantDAO rdi = new RestaurantDAOImpl();
		RestaurantModel rm = new RestaurantModel(restaurantName, deliveryTime, cuisineType, address, ratings, false, adminId, restaurantImage);
		boolean res = rdi.addRestaurant(rm);
		
		if(res == true)
		{
			RequestDispatcher rd = req.getRequestDispatcher("adminDashboard.jsp");
			rd.forward(req, resp);
		}
		
	}

}
