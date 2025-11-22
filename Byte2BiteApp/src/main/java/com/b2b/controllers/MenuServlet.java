package com.b2b.controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.dao.MenuDAO;
import com.b2b.daoimpl.MenuDAOImpl;
import com.b2b.models.MenuModel;

/**
 * Servlet implementation class MenuServlet
 */
@WebServlet("/menuServlet")
public class MenuServlet extends HttpServlet {
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		int restId = Integer.parseInt( req.getParameter("restId"));
		MenuDAO md = new MenuDAOImpl();
		 List<MenuModel> menus = md.getMenuOnRestId(restId);
		 HttpSession session = req.getSession();
		 session.setAttribute("menus", menus);
		 session.setAttribute("restName", req.getParameter("restName"));
		 resp.sendRedirect("menu.jsp");
	}

}
