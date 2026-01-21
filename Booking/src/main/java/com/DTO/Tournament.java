package com.DTO;

import java.sql.Date;

public class Tournament {
	
	public int getT_ID() {
		return T_ID;
	}
	public void setT_ID(int t_ID) {
		T_ID = t_ID;
	}
	public String getT_Name() {
		return T_Name;
	}
	public void setT_Name(String t_Name) {
		T_Name = t_Name;
	}
	public Date getT_startdate() {
		return T_startdate;
	}
	public void setT_startdate(Date t_startdate) {
		T_startdate = t_startdate;
	}
	public Date getT_end_date() {
		return T_end_date;
	}
	public void setT_end_date(Date t_end_date) {
		T_end_date = t_end_date;
	}
	public String getT_status() {
		return T_status;
	}
	public void setT_status(String t_status) {
		T_status = t_status;
	}
	private int T_ID;
	private String T_Name;
	private Date T_startdate;
	private Date T_end_date;
	private String T_status;
	public Tournament(int t_ID, String t_Name, Date t_startdate, Date t_end_date, String t_status) {
		super();
		T_ID = t_ID;
		T_Name = t_Name;
		T_startdate = t_startdate;
		T_end_date = t_end_date;
		T_status = t_status;
	}

}
