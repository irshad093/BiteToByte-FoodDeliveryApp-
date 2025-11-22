package com.b2b.controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.b2b.dao.AdminDAO;
import com.b2b.daoimpl.AdminDAOImpl;
import com.b2b.models.AdminModel;

/**
 * Servlet implementation class AdminRegisterServlet
 */
@WebServlet("/adminRegisterServlet")
public class AdminRegisterServlet extends HttpServlet 
{
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
			String username = req.getParameter("username");
			String email = req.getParameter("email");
			String password = req.getParameter("password");
			
			AdminDAO adm = new AdminDAOImpl();
			AdminModel am = new AdminModel(username, password, email);
			
			boolean res = adm.addAdmin(am);
			if(res == true)
			{
				resp.sendRedirect("adminLogin.jsp");
			}
			else
			{
				resp.getWriter().print("<h1>Not Register!</h1>");
			}
	}
	
}
