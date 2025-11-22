package com.b2b.controllers;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.dao.ConfirmOrderDAO;
import com.b2b.daoimpl.ConfirmOrderDAOImpl;
import com.b2b.models.Cart;
import com.b2b.models.UserModel;

@WebServlet("/confirmServlet")
public class ConfirmServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ConfirmOrderDAO cd = new ConfirmOrderDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        try {
            // Values from session
        	UserModel currentUser = (UserModel) session.getAttribute("loggedUser");
            if (currentUser == null) {
                currentUser = (UserModel) session.getAttribute("userOtp");
            }
            int userId = currentUser.getId();
            int restaurantId = (int) session.getAttribute("restaurantId");
            Cart cart = (Cart) session.getAttribute("cart");
            double total = (double) session.getAttribute("total");

            // Values from form
            String paymentMode = request.getParameter("paymentMode");
            String address = request.getParameter("address");

            if (cart == null || cart.map.isEmpty()) {
                response.getWriter().println("Cart is empty. Cannot place order.");
                return;
            }

            // Call DAO to place order
            boolean success = cd.placeOrder(userId, restaurantId, cart, total, paymentMode);

            if (success) {
                // Clear cart after successful order
                session.removeAttribute("cart");
                session.removeAttribute("total");

                RequestDispatcher rd = request.getRequestDispatcher("successOrder.jsp");
                rd.forward(request, response);
                
            } else {
                response.getWriter().println("<h2>Order failed. Please try again.</h2>");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("<h2>Error while placing order: " + e.getMessage() + "</h2>");
        }
    }
}
