package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDateTime;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DAO.DBLogic;

@WebServlet("/addmatch")
public class addmatch extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String t1=req.getParameter("t1name");
		String t2=req.getParameter("t2name");
		int tid=Integer.parseInt(req.getParameter("tid1"));
		LocalDateTime date=LocalDateTime.parse(req.getParameter("mstart"));
		String stadium=req.getParameter("stadium");
		
		try {
			String msg=DBLogic.addMatch(t1,t2,date,stadium,tid);
			if(msg.equals("success")) {
				resp.sendRedirect("addmatch.jsp?tid="+tid);
			}

		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
