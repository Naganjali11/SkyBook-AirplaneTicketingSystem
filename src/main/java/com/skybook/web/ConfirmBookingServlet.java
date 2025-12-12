package com.skybook.web;

import com.skybook.dao.BookingDAO;
import com.skybook.dao.FlightDAO;
import com.skybook.model.Booking;
import com.skybook.model.Flight;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/confirm-booking")
public class ConfirmBookingServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();
    private final FlightDAO  flightDAO  = new FlightDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        boolean success = false;
        Booking booking = null;
        Flight  flight  = null;

        try {
            int flightId = Integer.parseInt(request.getParameter("flightId"));
            String name  = request.getParameter("name");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            int seats    = Integer.parseInt(request.getParameter("seats"));

            // 1) load flight for summary
            flight = flightDAO.getFlightById(flightId);

            // 2) create Booking object and insert using existing DAO method
            booking = new Booking();
            booking.setFlightId(flightId);
            booking.setPassengerName(name);
            booking.setPassengerEmail(email);
            booking.setPassengerPhone(phone);
            booking.setSeatsBooked(seats);

            
            bookingDAO.createBooking(booking);   

            success = true;

        } catch (Exception e) {
            e.printStackTrace();
            success = false;
        }

        // 3) pass data to booking-summary.jsp
        request.setAttribute("success", success);
        request.setAttribute("booking", booking);
        request.setAttribute("flight",  flight);

        request.getRequestDispatcher("booking-summary.jsp")
               .forward(request, response);
    }
}
