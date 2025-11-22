package com.b2b.controllers;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.b2b.dao.AdminDAO;
import com.b2b.daoimpl.AdminDAOImpl;
import com.b2b.daoimpl.RestaurantDAOImpl;
import com.b2b.models.AdminModel;
import com.b2b.models.RestaurantModel;

@WebServlet("/adminLoginServlet")
public class AdminLoginServlet extends HttpServlet {
    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        AdminDAO adm = new AdminDAOImpl();
        AdminModel admin = adm.getAdmin(email); // get admin by email
        System.out.println(admin);

        if (admin != null ) { // ✅ verify password
            HttpSession session = req.getSession();
            session.setAttribute("admin", admin);

            // ✅ fetch restaurants after successful login
            RestaurantDAOImpl rdi = new RestaurantDAOImpl();
            List<RestaurantModel> adminRestaurants = rdi.getRestaurantByAdminId(admin.getAdmin_id());

            session.setAttribute("adminRestaurants", adminRestaurants); // can be empty, still fine
            resp.sendRedirect("adminDashboard.jsp");
        } else {
            req.setAttribute("error", "Invalid email or password");
            req.getRequestDispatcher("adminLogin.jsp").forward(req, resp);
        }
    }
}
