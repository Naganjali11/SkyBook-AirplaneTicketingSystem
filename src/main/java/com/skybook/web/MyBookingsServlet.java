package com.skybook.web;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import com.skybook.dao.BookingDAO;
import com.skybook.model.Booking;
import com.skybook.model.User;

@WebServlet("/my-bookings")
public class MyBookingsServlet extends HttpServlet {

    private BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedUser") == null) {
            response.sendRedirect("customer-login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedUser");

        try {
            List<Booking> bookings = bookingDAO.getBookingsByEmail(user.getEmail());
            request.setAttribute("bookings", bookings);

            RequestDispatcher rd = request.getRequestDispatcher("customer-bookings.jsp");
            rd.forward(request, response);
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
