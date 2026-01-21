package com.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.DAO.DBLogic;
import com.DTO.Match;
import com.DTO.StandInfo;

@WebServlet("/viewStadiumAdmin")
public class ViewStadiumAdmin extends HttpServlet {

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            int matchId = Integer.parseInt(req.getParameter("matchId"));

            Match match = DBLogic.getMatchById(matchId);

            if (match == null) {
                resp.sendRedirect("A-matches.jsp");
                return;
            }

            List<StandInfo> standData =
                    DBLogic.getStadiumData(matchId, match.getStadium());

            req.setAttribute("standData", standData);
            req.setAttribute("stadiumName", match.getStadium());
            req.setAttribute("selectedMatchId", matchId);

            RequestDispatcher rd =
                    req.getRequestDispatcher("A-matches.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("A-matches.jsp");
        }
    }
}
