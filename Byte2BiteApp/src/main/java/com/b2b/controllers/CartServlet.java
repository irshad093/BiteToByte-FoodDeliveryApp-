package com.b2b.controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.dao.MenuDAO;
import com.b2b.daoimpl.MenuDAOImpl;
import com.b2b.models.Cart;
import com.b2b.models.CartItem;
import com.b2b.models.MenuModel;

/**
 * Servlet implementation class CartServlet
 */
@WebServlet("/cartServlet")
public class CartServlet extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		HttpSession session = req.getSession();
		Cart cart=(Cart) session.getAttribute("cart");
		
		if(cart == null)
		{
			cart = new Cart();
			session.setAttribute("cart", cart);
		}
		
		if("add".equals(req.getParameter("action")))
		{
			addItemToCart(req,cart);
		}
		else if("update".equals(req.getParameter("action")))
		{
			updateCartItem(req,cart);
		}
		else if("delete".equals(req.getParameter("action")))
		{
			removeItemFromCart(req,cart);
		}
		
		session.setAttribute("cart", cart);
		resp.sendRedirect("cart.jsp");
	}



	private void addItemToCart(HttpServletRequest req, Cart cart) 
	{
		int itemId = Integer.parseInt(req.getParameter("itemId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));
		
		MenuDAO md = new MenuDAOImpl();
		MenuModel menuItem = md.getItemByMenuId(itemId);
		
		HttpSession session = req.getSession();
		session.setAttribute("restaurantId", menuItem.getRestaurantId());
		
		if(menuItem != null)
		{
			CartItem item = new CartItem(
				menuItem.getMenuId(),
				menuItem.getRestaurantId(),
				menuItem.getItemName(),
				quantity,
				menuItem.getPrice(),
				quantity*menuItem.getPrice()
				);
			cart.add(item);
			
		}
		
	}
	

	private void updateCartItem(HttpServletRequest req, Cart cart) {
		
		int itemId = Integer.parseInt(req.getParameter("itemId"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));
		
		cart.update(itemId, quantity);
	}
	
	private void removeItemFromCart(HttpServletRequest req, Cart cart) 
	{
		int itemId = Integer.parseInt(req.getParameter("itemId"));		
		cart.delete(itemId);
	}
	
	
	
	
}











