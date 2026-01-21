package com.controller;

import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import java.time.LocalDateTime;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DAO.DBLogic;


@WebServlet("/addtour")
public class addtournament extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
	
		
		String name=req.getParameter("tname");
		String start=req.getParameter("tstart");
		String end=req.getParameter("tend");
		try {
			String msg=DBLogic.addTournament(name, start, end);
			if(msg.equals("success")) {
				resp.sendRedirect(req.getContextPath()+"/tour");
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}
}
