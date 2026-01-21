package com.DTO;

public class SeatInfo {
    private int seatId;
    private int standId;
    private int seatNumber;
    private String status;
    private String standName; 
    private String matchName; 

    public SeatInfo() {}

    
    public String getStandName() { return standName; }
    public void setStandName(String standName) { this.standName = standName; }
    
    public String getMatchName() { return matchName; }
    public void setMatchName(String matchName) { this.matchName = matchName; }

    
    public int getSeatId() { return seatId; }
    public void setSeatId(int seatId) { this.seatId = seatId; }
    public int getStandId() { return standId; }
    public void setStandId(int standId) { this.standId = standId; }
    public int getSeatNumber() { return seatNumber; }
    public void setSeatNumber(int seatNumber) { this.seatNumber = seatNumber; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    
    public boolean isBooked() {
        return "BOOKED".equalsIgnoreCase(status);
    }
}