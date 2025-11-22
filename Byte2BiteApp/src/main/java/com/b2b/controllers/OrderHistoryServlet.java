package com.b2b.controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.dao.OrderHistoryDAO;
import com.b2b.daoimpl.OrderHistoryDAOImpl;
import com.b2b.models.OrderHistoryModel;
import com.b2b.models.UserModel;

/**
 * Servlet implementation class OrderHistoryServlet
 */
@WebServlet("/orderHistoryServlet")
public class OrderHistoryServlet extends HttpServlet 
{
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{	
        HttpSession session = req.getSession();

		
		UserModel currentUser = (UserModel) session.getAttribute("loggedUser");
        if (currentUser == null) {
            currentUser = (UserModel) session.getAttribute("userOtp");
        }
        
        int userId = currentUser.getId();
        
        OrderHistoryDAO ohd =new OrderHistoryDAOImpl();
        List<OrderHistoryModel> orders = ohd.fetchOrdersByUser(userId);
        
        if(orders != null)
        {
        	session.setAttribute("orders", orders);
        	resp.sendRedirect("orderhistory.jsp");
        }
	}
}
