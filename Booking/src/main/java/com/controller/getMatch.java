package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.DBLogic;
import com.DTO.Match;

@WebServlet("/matches")
public class getMatch extends HttpServlet {
	
	
	@Override
	protected void service(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		try {
			List<Match> l1= DBLogic.getmatches();
			System.out.println(l1);
			
			if(!l1.isEmpty()) {
				
				HttpSession hs=req.getSession(false);
				hs.setAttribute("matches", l1);
				
				resp.sendRedirect("matches.jsp");
				
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
