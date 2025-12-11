package com.skybook.web;

import com.skybook.dao.UserDAO;
import com.skybook.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;

@WebServlet("/customer-register")
public class CustomerRegisterServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    // GET: open the registration page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("customer-register.jsp").forward(request, response);
    }

    // POST: handle form submit
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        User user = new User();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole("CUSTOMER");

        try {
            userDAO.saveUser(user);
            // go to login after successful registration
            response.sendRedirect("customer-login.jsp");
        } catch (SQLIntegrityConstraintViolationException e) {
            // email already exists
            request.setAttribute("error",
                    "Email already registered. Please login or use another email.");
            request.getRequestDispatcher("customer-register.jsp")
                   .forward(request, response);
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }
}
