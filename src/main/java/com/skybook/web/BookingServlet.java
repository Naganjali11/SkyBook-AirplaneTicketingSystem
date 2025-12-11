package com.skybook.web;

import java.io.IOException;

import com.skybook.dao.BookingDAO;
import com.skybook.dao.FlightDAO;
import com.skybook.model.Booking;
import com.skybook.model.Flight;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/book")
public class BookingServlet extends HttpServlet {

    private FlightDAO flightDAO = new FlightDAO();
    private BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int flightId = Integer.parseInt(request.getParameter("flightId"));
        Flight flight = flightDAO.getFlightById(flightId);

        request.setAttribute("flight", flight);
        request.getRequestDispatcher("/booking-form.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int flightId = Integer.parseInt(request.getParameter("flightId"));
        String name   = request.getParameter("passengerName");
        String email  = request.getParameter("passengerEmail");
        String phone  = request.getParameter("passengerPhone");
        String seatsStr = request.getParameter("seats");

        String error = null;
        int seats = 0;

        if (name == null || name.trim().isEmpty()) {
            error = "Name is required";
        } else if (seatsStr == null || seatsStr.trim().isEmpty()) {
            error = "Seats is required";
        } else {
            try {
                seats = Integer.parseInt(seatsStr);
                if (seats <= 0) {
                    error = "Seats must be greater than 0";
                }
            } catch (NumberFormatException e) {
                error = "Seats must be a number";
            }
        }

        if (error != null) {
            request.setAttribute("error", error);
            Flight flight = flightDAO.getFlightById(flightId);
            request.setAttribute("flight", flight);
            request.getRequestDispatcher("/booking-form.jsp").forward(request, response);
            return;
        }

        Booking booking = new Booking();
        booking.setFlightId(flightId);
        booking.setPassengerName(name);
        booking.setPassengerEmail(email);
        booking.setPassengerPhone(phone);
        booking.setSeatsBooked(seats);

        boolean bookingOk = bookingDAO.createBooking(booking);
        boolean seatsOk = false;
        if (bookingOk) {
            seatsOk = flightDAO.updateAvailableSeats(flightId, seats);
        }

        Flight flight = flightDAO.getFlightById(flightId);
        boolean success = bookingOk && seatsOk;

        request.setAttribute("success", success);
        request.setAttribute("booking", booking);
        request.setAttribute("flight", flight);

        request.getRequestDispatcher("/booking-summary.jsp").forward(request, response);
    }


}
