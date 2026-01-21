package com.controller;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.DAO.DBLogic;
import com.DTO.users;

@WebServlet("/bookSeatsuser")
public class BookSeatsServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            // inputs from JSP form
//            int matchId = Integer.parseInt(req.getParameter("matchId"));
        	String matchIdStr = req.getParameter("matchId");

        	if (matchIdStr == null || matchIdStr.trim().isEmpty()) {
        	    HttpSession hs = req.getSession();
        	    hs.setAttribute("msg", "Invalid match. Please reopen stadium.");
        	    resp.sendRedirect("matches.jsp");
        	    return;
        	}

        	int matchId = Integer.parseInt(matchIdStr);

            String stadium = req.getParameter("stadium");
            String stand = req.getParameter("stand");
            String[] seats = req.getParameterValues("seatNumbers");

            if (seats == null || seats.length == 0) {
                HttpSession hs = req.getSession();
                hs.setAttribute("msg", "No seats selected");
                resp.sendRedirect("viewStadium?matchId=" + matchId);
                return;
            }

            // convert seat numbers to int[]
            int[] seatNumbers = new int[seats.length];
            for (int i = 0; i < seats.length; i++) {
                seatNumbers[i] = Integer.parseInt(seats[i]);
            }

            // DB call
//            DBLogic.bookSeats(matchId, stadium, stand, seatNumbers);
         // user id from session
            
            
            
            users u = (users) req.getSession().getAttribute("user");
            int userId = u.getId();

            // book seats
            DBLogic.bookSeats(matchId, stadium, stand, seatNumbers);

            // get standId
            int standId = DBLogic.getStandId(stadium, stand);

            // insert booking rows
            DBLogic.insertBookings(matchId, standId, seatNumbers, userId);


            // success message
            HttpSession hs = req.getSession();
            hs.setAttribute("msg", "Seats booked successfully");

            resp.sendRedirect("viewStadium?matchId=" + matchId);

        } catch (SQLException e) {
            e.printStackTrace();
            resp.sendRedirect("matches.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("matches.jsp");
        }
    }
}
