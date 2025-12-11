package com.skybook.model;

import java.sql.Timestamp;

public class Flight {

    private int id;
    private int airlineId;
    private String flightNumber;
    private String sourceCity;
    private String destCity;
    private Timestamp departureTime;
    private Timestamp arrivalTime;
    private int totalSeats;
    private int availableSeats;
    private double price;
    private String status;

    // New field for airline name (from airlines table)
    private String airlineName;

    public int getId() {
        return id;
    }
    public void setId(int id) {
        this.id = id;
    }

    public int getAirlineId() {
        return airlineId;
    }
    public void setAirlineId(int airlineId) {
        this.airlineId = airlineId;
    }

    public String getFlightNumber() {
        return flightNumber;
    }
    public void setFlightNumber(String flightNumber) {
        this.flightNumber = flightNumber;
    }

    public String getSourceCity() {
        return sourceCity;
    }
    public void setSourceCity(String sourceCity) {
        this.sourceCity = sourceCity;
    }

    public String getDestCity() {
        return destCity;
    }
    public void setDestCity(String destCity) {
        this.destCity = destCity;
    }

    public Timestamp getDepartureTime() {
        return departureTime;
    }
    public void setDepartureTime(Timestamp departureTime) {
        this.departureTime = departureTime;
    }

    public Timestamp getArrivalTime() {
        return arrivalTime;
    }
    public void setArrivalTime(Timestamp arrivalTime) {
        this.arrivalTime = arrivalTime;
    }

    public int getTotalSeats() {
        return totalSeats;
    }
    public void setTotalSeats(int totalSeats) {
        this.totalSeats = totalSeats;
    }

    public int getAvailableSeats() {
        return availableSeats;
    }
    public void setAvailableSeats(int availableSeats) {
        this.availableSeats = availableSeats;
    }

    public double getPrice() {
        return price;
    }
    public void setPrice(double price) {
        this.price = price;
    }

    public String getStatus() {
        return status;
    }
    public void setStatus(String status) {
        this.status = status;
    }

    // New getter/setter
    public String getAirlineName() {
        return airlineName;
    }
    public void setAirlineName(String airlineName) {
        this.airlineName = airlineName;
    }
}
