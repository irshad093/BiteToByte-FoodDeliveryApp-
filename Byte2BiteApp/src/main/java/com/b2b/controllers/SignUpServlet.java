package com.b2b.controllers;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.b2b.dao.UserDAO;
import com.b2b.daoimpl.UserDAOImpl;
import com.b2b.models.UserModel;

/**
 * Servlet implementation class SignUpServlet
 */
@WebServlet("/signUpServlet")
public class SignUpServlet extends HttpServlet 
{
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		String username = req.getParameter("username");
		String email = req.getParameter("email");
		String password = req.getParameter("password");
		String phonenumber = req.getParameter("phonenumber");
		String address = req.getParameter("address");
		
		UserModel um = new UserModel(email,username,password,address,phonenumber);
		UserDAO ud = new UserDAOImpl();
		boolean res = ud.addUser(um);
		
		if(res == true)
		{
			resp.sendRedirect("login.jsp");
		}
		else
		{
			resp.sendRedirect("failure.jsp");
		}
	}
}
