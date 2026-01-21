package com.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.DAO.DBLogic;
import com.DTO.Tournament;

@WebServlet("/gettour")
public class getTournaments extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // Fetch the list of tournaments from your DAO
            List<Tournament> l1 = DBLogic.getTournaments();
            
            // Set as request attribute and forward for better data handling
            req.setAttribute("tournaments", l1);
            req.getRequestDispatcher("utour.jsp").forward(req, resp);
            
        } catch (SQLException e) {
            e.printStackTrace();
            resp.sendError(500, "Database Error");
        }
    }
}