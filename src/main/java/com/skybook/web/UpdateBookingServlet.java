package com.skybook.web;

import com.skybook.dao.BookingDAO;
import com.skybook.model.Booking;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/update-booking")
public class UpdateBookingServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isBlank()) {
            response.sendRedirect("admin");   // no id → back to admin list
            return;
        }

        int id = Integer.parseInt(idParam);
        Booking booking = bookingDAO.getBookingById(id);

        if (booking == null) {
            response.sendRedirect("admin");   // unknown id → back to admin list
            return;
        }

        request.setAttribute("booking", booking);
        request.getRequestDispatcher("/update-booking.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id       = Integer.parseInt(request.getParameter("id"));
        String name  = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        int seats    = Integer.parseInt(request.getParameter("seats"));

        Booking booking = bookingDAO.getBookingById(id);
        if (booking != null) {
            booking.setPassengerName(name);
            booking.setPassengerEmail(email);
            booking.setPassengerPhone(phone);
            booking.setSeatsBooked(seats);

            bookingDAO.updateBooking(booking);
        }

        // After update, go back to admin bookings page
        response.sendRedirect("admin");
    }
}
