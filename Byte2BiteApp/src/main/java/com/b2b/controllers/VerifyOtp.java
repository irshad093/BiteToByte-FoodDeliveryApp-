package com.b2b.controllers;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/verifyOtp")
public class VerifyOtp extends HttpServlet 
{
	private PrintWriter out;

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{	
		out = resp.getWriter();
		String verifyOtp =req.getParameter("otp");
		
		HttpSession session =req.getSession();
		int generatedOtp = (int) session.getAttribute("otp");
		int otp = Integer.parseInt(verifyOtp);
		String username = (String)session.getAttribute("username");
		
		if(otp==generatedOtp)
		{
			req.setAttribute("otp", otp);
			resp.sendRedirect("homeServlet");
			
		}
		else
		{
			out.println("Incorrect OTP entered!");
		}
	}
}
