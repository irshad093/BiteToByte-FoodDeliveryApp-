package com.b2b.controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.b2b.dao.MenuDAO;
import com.b2b.daoimpl.MenuDAOImpl;
import com.b2b.models.MenuModel;

/**
 * Servlet implementation class AddMenuServlet
 */
@WebServlet("/addMenuServlet")
public class AddMenuServlet extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		int restaurantId = Integer.parseInt(req.getParameter("restaurantId"));
        String itemName = req.getParameter("itemName");
        double price = Double.parseDouble(req.getParameter("price"));
        String description = req.getParameter("description");
        String imgPath = req.getParameter("imgPath");
        int isActive = Integer.parseInt(req.getParameter("isActive"));
        
        MenuModel mm = new MenuModel(restaurantId, itemName, price, description, isActive, imgPath);
        MenuDAO mdo = new MenuDAOImpl();
        boolean isInserted = mdo.addMenuItem(mm);
        
        if (isInserted) {
            resp.sendRedirect("manageMenu.jsp?success=true");
        } else {
            resp.sendRedirect("addMenu.jsp?error=true");
        }
	}

}
