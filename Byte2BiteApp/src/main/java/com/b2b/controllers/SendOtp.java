package com.b2b.controllers;
import java.io.IOException;
import java.io.PrintWriter;
import java.util.Random;

import javax.mail.MessagingException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.dao.UserDAO;
import com.b2b.daoimpl.UserDAOImpl;
import com.b2b.models.UserModel;
import com.b2b.util.EmailUtility;

@WebServlet("/sendOtp")
public class SendOtp extends HttpServlet 
{
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException 
	{
		PrintWriter out = resp.getWriter();
		String email = req.getParameter("email");
		
		UserDAO ud = new UserDAOImpl();
		UserModel userOtp = ud.getUser(email);
		
		
			if(userOtp != null)
			{
				Random rand = new Random();
				int otp = 100000 + rand.nextInt(900000); 

				
				HttpSession session=req.getSession();
				session.setAttribute("email", email);
				session.setAttribute("otp", otp);
				session.setAttribute("userOtp", userOtp);
				
				
				try 
				{
					EmailUtility.sendEmail(email, "Login Verification OTP", "Dear "+userOtp.getUsername()+", \n\nYour OTP code for Login is : "+otp+"\n\n\nBest regards,\nByte2Bite Team");
				}
				catch (MessagingException e) 
				{
					
					e.printStackTrace();
				}
				
				resp.sendRedirect("verifyOtp.jsp");
				
			}
			else
			{
				out.println("<h1>Entered email is wrong, Register or Enter Correct.</h1>");
			}
		
	}
}
