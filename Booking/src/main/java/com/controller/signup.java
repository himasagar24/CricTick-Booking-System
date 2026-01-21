package com.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DAO.DBLogic;
import com.email.EmailUtil;



@WebServlet("/signup")
public class signup extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String name=req.getParameter("name");
		String email=req.getParameter("email");
		String pass=req.getParameter("pass");
		long phone=Long.parseLong(req.getParameter("phone"));
		
		try {
			String msg=DBLogic.insertData(email, pass, name, phone);
			if(msg.equals("success")) {
				
				EmailUtil.sendEmail(
				    email,
				    "Welcome to CricTick 🎉",
				    "Hi " + name + ",\n\n" +
				    "Your account has been created successfully.\n\n" +
				    "Happy Booking!\n– CricTick Team"
				);

				resp.sendRedirect("index.jsp");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		
				
		
		
	
	}

}
