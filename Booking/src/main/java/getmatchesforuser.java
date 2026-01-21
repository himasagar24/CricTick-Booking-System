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

@WebServlet("/getMatch")
public class getmatchesforuser extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String tIdParam = req.getParameter("t_id");
        List<Match> matchList;

        try {
            if (tIdParam != null && !tIdParam.isEmpty()) {
                int tId = Integer.parseInt(tIdParam);
                matchList = DBLogic.getMatchesByTournament(tId);
            } else {
                matchList = DBLogic.getmatches();
            }

            HttpSession hs = req.getSession();
            hs.setAttribute("matches", matchList);
            resp.sendRedirect("umatches.jsp");

        } catch (SQLException e) {
            e.printStackTrace();
            resp.sendRedirect("error.jsp");
        }
    }
}