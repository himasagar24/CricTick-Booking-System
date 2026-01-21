package com.DTO;

import java.util.List;

public class StandInfo {

    private int standId;
    private String standName;
    private int capacity;
    private List<Integer> bookedSeats;

    public StandInfo(int standId, String standName,
                     int capacity, List<Integer> bookedSeats) {
        this.standId = standId;
        this.standName = standName;
        this.capacity = capacity;
        this.bookedSeats = bookedSeats;
    }

    public int getStandId() {
        return standId;
    }

    public String getStandName() {
        return standName;
    }

    public int getCapacity() {
        return capacity;
    }

    public List<Integer> getBookedSeats() {
        return bookedSeats;
    }
}
