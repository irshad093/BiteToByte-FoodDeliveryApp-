package com.b2b.controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.daoimpl.OrderItemDAOImpl;
import com.b2b.models.ViewItems;

/**
 * Servlet implementation class OrderServlet
 */
@WebServlet("/orderServlet")
public class OrderServlet extends HttpServlet {
	
	@Override
	public void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		int orderId = Integer.parseInt(req.getParameter("orderId"));
		
		OrderItemDAOImpl otd=new OrderItemDAOImpl();
		List<ViewItems> items = otd.getItemsByOrderId(orderId);
		System.out.println(items);

		if(!items.isEmpty())
		{
			HttpSession session = req.getSession();
			session.setAttribute("items", items);
			resp.sendRedirect("viewitems.jsp");
		}
	}

}
