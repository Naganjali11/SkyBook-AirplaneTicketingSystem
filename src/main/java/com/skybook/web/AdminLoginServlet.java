package com.skybook.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {

    private static final String ADMIN_USER = "admin";
    private static final String ADMIN_PASS = "admin123";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        if (ADMIN_USER.equals(username) && ADMIN_PASS.equals(password)) {
            // login success
            HttpSession session = request.getSession();
            session.setAttribute("adminUser", username);

            // go to dashboard (NOT to /admin)
            response.sendRedirect(request.getContextPath() + "/admin-dashboard.jsp");
        } else {
            // login failed
            request.setAttribute("error", "Invalid username or password");
            request.getRequestDispatcher("/admin-login.jsp").forward(request, response);
        }
    }
}
