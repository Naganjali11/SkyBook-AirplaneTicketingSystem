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

    private BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect("admin");
            return;
        }

        int id = Integer.parseInt(idParam);
        Booking booking = bookingDAO.getBookingById(id);

        if (booking == null) {
            response.sendRedirect("admin");
            return;
        }

        request.setAttribute("booking", booking);
        request.getRequestDispatcher("/update-booking.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id      = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        int seats   = Integer.parseInt(request.getParameter("seats"));

        Booking booking = bookingDAO.getBookingById(id);
        if (booking != null) {
            booking.setPassengerName(name);
            booking.setPassengerEmail(email);
            booking.setPassengerPhone(phone);
            booking.setSeatsBooked(seats);

            bookingDAO.updateBooking(booking);
        }

        response.sendRedirect("admin"); 
    }
}
