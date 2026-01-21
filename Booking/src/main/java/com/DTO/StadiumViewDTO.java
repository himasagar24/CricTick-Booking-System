package com.DTO;

import java.util.List;

public class StadiumViewDTO {

    private int matchId;
    private String stadiumName;
    private List<StandInfo> stands;

    public StadiumViewDTO(int matchId, String stadiumName, List<StandInfo> stands) {
        this.matchId = matchId;
        this.stadiumName = stadiumName;
        this.stands = stands;
    }

    public int getMatchId() {
        return matchId;
    }

    public String getStadiumName() {
        return stadiumName;
    }

    public List<StandInfo> getStands() {
        return stands;
    }
}
