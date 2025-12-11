package com.skybook.web;

import java.io.IOException;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.skybook.dao.UserDAO;
import com.skybook.model.User;

@WebServlet("/customer-login")
public class CustomerLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            User user = userDAO.validateUser(email, password);

            if (user != null) {
                // SUCCESS PART – paste here (replaces old forward)
                HttpSession session = request.getSession();
                session.setAttribute("loggedUser", user);

                // just go to dashboard; don't load bookings yet
                RequestDispatcher rd = request.getRequestDispatcher("customer-dashboard.jsp");
                rd.forward(request, response);

            } else {
                // login failed
                request.setAttribute("message", "Invalid email or password");
                RequestDispatcher rd = request.getRequestDispatcher("customer-login.jsp");
                rd.forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher rd = request.getRequestDispatcher("customer-login.jsp");
        rd.forward(request, response);
    }
}
