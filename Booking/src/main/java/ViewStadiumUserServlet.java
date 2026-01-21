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

@WebServlet("/viewUserStadium")
public class ViewStadiumUserServlet extends HttpServlet {

    @Override
    protected void service(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        try {
            int matchId = Integer.parseInt(req.getParameter("matchId"));

            Match match = DBLogic.getMatchById(matchId);
            if (match == null) {
                resp.sendRedirect("matches.jsp");
                return;
            }

            List<StandInfo> standData =
                    DBLogic.getStadiumData(matchId, match.getStadium());

            req.getSession().setAttribute("matches", DBLogic.getmatches());

            req.setAttribute("standData", standData);
            req.setAttribute("stadiumName", match.getStadium());
            req.setAttribute("selectedMatchId", matchId);

            RequestDispatcher rd = req.getRequestDispatcher("umatches.jsp");
            rd.forward(req, resp);

        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect("matches.jsp");
        }
    }
}
