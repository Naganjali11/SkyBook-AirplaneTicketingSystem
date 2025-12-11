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
import java.util.List;

@WebServlet("/admin-flights")
public class AdminFlightsServlet extends HttpServlet {

    private FlightDAO flightDAO = new FlightDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("adminUser") == null) {
            response.sendRedirect("admin-login.jsp");
            return;
        }

        List<Flight> flights = flightDAO.getAllFlights();
        request.setAttribute("flights", flights);
        request.getRequestDispatcher("/admin-flights.jsp").forward(request, response);
    }
}
