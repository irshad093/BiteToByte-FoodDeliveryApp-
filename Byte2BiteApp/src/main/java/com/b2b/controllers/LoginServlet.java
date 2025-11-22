package com.b2b.controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.dao.UserDAO;
import com.b2b.daoimpl.UserDAOImpl;
import com.b2b.models.UserModel;

/**
 * Servlet implementation class LoginServlet
 */
@WebServlet("/loginServlet")
public class LoginServlet extends HttpServlet 
{

	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		
		UserDAO ud = new UserDAOImpl();
		UserModel loggedUser = ud.getUser(email);
		
		if(loggedUser != null)
		{
			if(password.equals(loggedUser.getPassword()))
			{
				HttpSession session = req.getSession();
				session.setAttribute("loggedUser", loggedUser);
				resp.sendRedirect("homeServlet");
			}
		}
		else
		{
			resp.sendRedirect("login.jsp");
		}
	}
}
