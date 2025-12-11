package com.skybook.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;
import com.skybook.dao.FlightDAO;
import com.skybook.model.Flight;

@WebServlet("/flights")
public class FlightServlet extends HttpServlet {
    private FlightDAO flightDAO = new FlightDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String sourceCity = request.getParameter("sourceCity");
        String destCity = request.getParameter("destCity");

        System.out.println("=== FlightServlet ===");
        System.out.println("sourceCity = " + sourceCity);
        System.out.println("destCity   = " + destCity);

        if (sourceCity != null && destCity != null &&
            !sourceCity.trim().isEmpty() && !destCity.trim().isEmpty()) {

            java.util.List<com.skybook.model.Flight> flights =
                    new com.skybook.dao.FlightDAO().searchFlights(sourceCity, destCity);

            System.out.println("flights size = " + (flights == null ? "null" : flights.size()));

            request.setAttribute("flights", flights);
            request.setAttribute("sourceCity", sourceCity);
            request.setAttribute("destCity", destCity);
            request.getRequestDispatcher("/search-results.jsp").forward(request, response);
        } else {
            System.out.println("Missing parameters, redirecting to index.jsp");
            response.sendRedirect("index.jsp");
        }
    }
}
