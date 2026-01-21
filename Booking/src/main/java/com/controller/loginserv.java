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
import com.DTO.Tournament;
import com.DTO.users;

@WebServlet("/login")
public class loginserv extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String pass  = req.getParameter("password");

        try {
            users u1 = DBLogic.fetch(email, pass);

            if (u1 == null) {
                resp.sendRedirect("login.jsp");
                return;
            }

            HttpSession hs = req.getSession(true);

            hs.setAttribute("user", u1);                 
            hs.setAttribute("user_id", u1.getId()); 

            // tournaments
            List<Tournament> l1 = DBLogic.getTournaments();
            if (!l1.isEmpty()) {
                hs.setAttribute("T_list", l1);
            }

            if (u1.getRole().equalsIgnoreCase("admin")) {
                resp.sendRedirect("A-home.jsp");
            } else if (u1.getRole().equalsIgnoreCase("sadmin")) {
                resp.sendRedirect("s-home.jsp");
            } else {
                resp.sendRedirect("home.jsp");
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
