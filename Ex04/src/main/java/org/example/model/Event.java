package org.example.model;

public class Event {
    private int id;
    private String name;
    private String date;
    private double price;
    private int remainingTickets;

    public Event(int id, String name, String date, double price, int remainingTickets) {
        this.id = id; this.name = name; this.date = date; this.price = price; this.remainingTickets = remainingTickets;
    }

    public int getId() { return id; }
    public String getName() { return name; }
    public String getDate() { return date; }
    public double getPrice() { return price; }
    public int getRemainingTickets() { return remainingTickets; }
}