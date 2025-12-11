package com.skybook.dao;

import com.skybook.model.Flight;
import java.util.List;

public class TestFlightDAO {
    public static void main(String[] args) {
        FlightDAO dao = new FlightDAO();
        
        // Test 1: Search flights
        System.out.println("=== Testing Search Flights ===");
        List<Flight> flights = dao.searchFlights("Delhi", "Mumbai");
        for (Flight f : flights) {
            System.out.println(f.getFlightNumber() + " - " + f.getSourceCity() + " to " + 
                             f.getDestCity() + " - ₹" + f.getPrice() + " - Seats: " + f.getAvailableSeats());
        }
        
        // Test 2: Get flight by ID
        System.out.println("\n=== Testing Get Flight by ID ===");
        Flight flight = dao.getFlightById(1);
        if (flight != null) {
            System.out.println("Flight found: " + flight.getFlightNumber());
        }
        
        // Test 3: All flights
        System.out.println("\n=== Testing Get All Flights ===");
        List<Flight> allFlights = dao.getAllFlights();
        System.out.println("Total flights: " + allFlights.size());
    }
}
