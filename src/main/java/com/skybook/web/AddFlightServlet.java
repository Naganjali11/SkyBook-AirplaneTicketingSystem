package com.skybook.web;

import com.skybook.dao.FlightDAO;
import com.skybook.model.Flight;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Timestamp;

@WebServlet("/add-flight")
public class AddFlightServlet extends HttpServlet {

    private FlightDAO flightDAO = new FlightDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        request.getRequestDispatcher("/add-flight.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        String error = null;

        try {
            // Read raw parameters
            String airlineIdStr   = request.getParameter("airlineId");
            String flightNumber   = request.getParameter("flightNumber");
            String sourceCity     = request.getParameter("sourceCity");
            String destCity       = request.getParameter("destCity");
            String depTimeStr     = request.getParameter("departureTime"); // yyyy-MM-dd HH:mm:ss
            String arrTimeStr     = request.getParameter("arrivalTime");   // yyyy-MM-dd HH:mm:ss
            String totalSeatsStr  = request.getParameter("totalSeats");
            String availSeatsStr  = request.getParameter("availableSeats");
            String priceStr       = request.getParameter("price");
            String status         = request.getParameter("status");

            // Basic null/empty validation
            if (flightNumber == null || flightNumber.trim().isEmpty()) {
                error = "Flight number is required";
            } else if (sourceCity == null || sourceCity.trim().isEmpty()
                    || destCity == null || destCity.trim().isEmpty()) {
                error = "Source and destination are required";
            }

            int airlineId = 0;
            int totalSeats = 0;
            int availableSeats = 0;
            double price = 0;
            Timestamp depTime = null;
            Timestamp arrTime = null;

            if (error == null) {
                // Parse numeric and time fields
                airlineId      = Integer.parseInt(airlineIdStr);
                totalSeats     = Integer.parseInt(totalSeatsStr);
                availableSeats = Integer.parseInt(availSeatsStr);
                price          = Double.parseDouble(priceStr);
                depTime        = Timestamp.valueOf(depTimeStr);
                arrTime        = Timestamp.valueOf(arrTimeStr);

                // More validation rules
                if (totalSeats <= 0) {
                    error = "Total seats must be greater than 0";
                } else if (availableSeats < 0 || availableSeats > totalSeats) {
                    error = "Available seats must be between 0 and total seats";
                } else if (price <= 0) {
                    error = "Price must be greater than 0";
                }
            }

            if (error != null) {
                request.setAttribute("error", error);
                request.getRequestDispatcher("/add-flight.jsp").forward(request, response);
                return;
            }

            // Build Flight object
            Flight f = new Flight();
            f.setAirlineId(airlineId);
            f.setFlightNumber(flightNumber);
            f.setSourceCity(sourceCity);
            f.setDestCity(destCity);
            f.setDepartureTime(depTime);
            f.setArrivalTime(arrTime);
            f.setTotalSeats(totalSeats);
            f.setAvailableSeats(availableSeats);
            f.setPrice(price);
            f.setStatus(status);

            boolean ok = flightDAO.insertFlight(f);
            if (ok) {
                response.sendRedirect("admin-flights");
            } else {
                request.setAttribute("error", "Failed to add flight (it already exists)");
                request.getRequestDispatcher("/add-flight.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Invalid input format (check numbers and dates)");
            request.getRequestDispatcher("/add-flight.jsp").forward(request, response);
        }
    }
}
