package com.DTO;

import java.time.LocalDateTime;

public class Match {
	private int id;
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getTeam1() {
		return team1;
	}
	public void setTeam1(String team1) {
		this.team1 = team1;
	}
	public String getTeam2() {
		return team2;
	}
	public void setTeam2(String team2) {
		this.team2 = team2;
	}
	public LocalDateTime getDate() {
		return date;
	}
	public void setDate(LocalDateTime date) {
		this.date = date;
	}
	public int getT_id() {
		return t_id;
	}
	public Match(int id, String team1, String team2, LocalDateTime date, int t_id,String stadium) {
		super();
		this.id = id;
		this.team1 = team1;
		this.team2 = team2;
		this.date = date;
		this.t_id = t_id;
		this.Stadium=stadium;
	}
	public void setT_id(int t_id) {
		this.t_id = t_id;
	}
	private String team1;
	private String team2;
	private LocalDateTime date;
	private int t_id;
	private String Stadium;
	public String getStadium() {
		return Stadium;
	}
	public void setStadium(String stadium) {
		Stadium = stadium;
	}

}
