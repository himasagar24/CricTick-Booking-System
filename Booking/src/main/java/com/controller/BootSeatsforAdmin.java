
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
import com.email.EmailUtil;

@WebServlet("/bookSeatsAdmin")
public class BootSeatsforAdmin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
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

            int[] seatNumbers = new int[seats.length];
            StringBuilder seatsBuilder = new StringBuilder();
            for (int i = 0; i < seats.length; i++) {
                seatNumbers[i] = Integer.parseInt(seats[i]);
                seatsBuilder.append(seatNumbers[i]).append(" ");
            }

  
            
            
            
            users u = (users) req.getSession().getAttribute("user");
            int userId = u.getId();

            DBLogic.bookSeats(matchId, stadium, stand, seatNumbers);

            int standId = DBLogic.getStandId(stadium, stand);

            DBLogic.insertBookings(matchId, standId, seatNumbers, userId);


            HttpSession hs = req.getSession();
            HttpSession session = req.getSession(false);

         users u1 = (users) session.getAttribute("user");

         String toEmail = u.getEmail();
         
        
         

         String subject = "🎟 Ticket Booked Successfully | CricTick";

         String body = 
        		 "<html>" +
        		 "<body style='margin: 0; padding: 0; background-color: #020617; font-family: sans-serif; color: #ffffff;'>" +
        		 "    <table width='100%' border='0' cellspacing='0' cellpadding='0' style='background-color: #020617; padding: 40px 0;'>" +
        		 "        <tr>" +
        		 "            <td align='center'>" +
        		 "                <table width='600' border='0' cellspacing='0' cellpadding='0' style='background-color: #0f172a; border-radius: 24px; border: 1px solid #1e293b; overflow: hidden;'>" +
        		 "                    " +
        		 "                    <tr>" +
        		 "                        <td align='center' style='padding: 40px 0; background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);'>" +
        		 "                            <h1 style='color: #bef264; margin: 0; font-size: 28px; letter-spacing: 2px;'>CricTick</h1>" +
        		 "                            <p style='color: #94a3b8; margin: 10px 0 0 0; font-size: 14px; text-transform: uppercase;'>Booking Confirmed</p>" +
        		 "                        </td>" +
        		 "                    </tr>" +
        		 "                    " +
        		 "                    <tr>" +
        		 "                        <td style='padding: 40px;'>" +
        		 "                            <h2 style='margin: 0; font-size: 22px;'>Hi " + u1.getName() + ",</h2>" +
        		 "                            <p style='color: #94a3b8; line-height: 1.6; margin: 20px 0;'>Your boundary-side experience is secured! Your ticket booking for the match has been successfully confirmed.</p>" +
        		 "                            " +
        		 "                            " +
        		 "                            <table width='100%' border='0' cellspacing='0' cellpadding='20' style='background-color: rgba(190, 242, 100, 0.05); border: 1px dashed #bef264; border-radius: 15px; margin: 30px 0;'>" +
        		 "                                <tr>" +
        		 "                                    <td>" +
        		 "                                        <div style='color: #bef264; font-size: 12px; font-weight: bold; margin-bottom: 5px;'>VENUE</div>" +
        		 "                                        <div style='font-size: 16px; font-weight: bold; color: #ffffff;'>" + stadium + "</div>" +
        		 "                                    </td>" +
        		 "                                    <td align='right'>" +
        		 "                                        <div style='color: #bef264; font-size: 12px; font-weight: bold; margin-bottom: 5px;'>STAND & SEATS</div>" +
        		 "                                        <div style='font-size: 16px; font-weight: bold; color: #ffffff;'>" + stand + " Stand: " + seatsBuilder + "</div>" +
        		 "                                    </td>" +
        		 "                                </tr>" +
        		 "                            </table>" +
        		 "                            " +
        		 "                            <p style='color: #94a3b8; line-height: 1.6;'>Please present your digital ticket at the gate for entry. Enjoy the match!</p>" +
        		 "                        </td>" +
        		 "                    </tr>" +
        		 "                    " +
        		 "                    <tr>" +
        		 "                        <td align='center' style='padding: 30px; border-top: 1px solid #1e293b; color: #64748b; font-size: 12px;'>" +
        		 "                            &copy; 2026 CricTick Team. All rights reserved." +
        		 "                        </td>" +
        		 "                    </tr>" +
        		 "                </table>" +
        		 "            </td>" +
        		 "        </tr>" +
        		 "    </table>" +
        		 "</body>" +
        		 "</html>";
         EmailUtil.sendEmail(toEmail, subject, body);

            hs.setAttribute("msg", "Seats booked successfully");

            resp.sendRedirect("matches.jsp");

        } catch (SQLException e) {
            e.printStackTrace();
            resp.sendRedirect("matches.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("matches.jsp");
        }
    }
}
