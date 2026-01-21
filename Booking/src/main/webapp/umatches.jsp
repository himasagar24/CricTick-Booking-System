<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.DTO.Match, com.DTO.StandInfo, java.time.format.DateTimeFormatter" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Match Schedule | CricTick</title>
    <%@ include file="nav.jsp" %>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;700;900&display=swap" rel="stylesheet">
    <style>
        :root { --accent: #bef264; --bg: #020617; }
        body { background-color: var(--bg); color: white; font-family: 'Outfit', sans-serif; margin: 0; }
        
        .modal-overlay {
            display: <%= (request.getAttribute("standData") != null) ? "flex" : "none" %>;
            position: fixed; z-index: 9999; left: 0; top: 0; 
            width: 100%; height: 100%;
            background: rgba(0, 0, 0, 0.9); backdrop-filter: blur(10px);
            align-items: center; justify-content: center;
            overflow: hidden; 
        }
        
        .modal-content {
            background: #0f172a; 
            width: 90%; 
            max-width: 650px; 
            max-height: 90vh; 
            border: 1px solid var(--accent);
            border-radius: 30px; 
            padding: 30px; 
            position: relative;
            overflow-y: auto; 
            box-shadow: 0 0 30px rgba(0,0,0,0.5);
        }

        .stadium-wrap {
            position: relative; width: 300px; height: 300px; margin: 40px auto;
            border-radius: 50%; border: 4px solid #334155;
            display: flex; align-items: center; justify-content: center;
        }
        .ground-center {
            width: 120px; height: 120px; background: #14532d;
            border-radius: 50%; border: 2px solid white;
        }
        .stand-link {
            position: absolute; background: #1e293b; color: white;
            padding: 8px 18px; border-radius: 8px; font-weight: bold;
            text-decoration: none; border: 1px solid var(--accent);
            font-size: 12px; transition: 0.3s;
        }
        .stand-link:hover { background: var(--accent); color: black; }
        .n { top: -15px; } .s { bottom: -15px; } .e { right: -15px; } .w { left: -15px; }

        .seat-grid { 
            display: grid; 
            grid-template-columns: repeat(auto-fill, minmax(40px, 1fr)); 
            gap: 10px; margin-top: 20px;
        }
        .seat-chk { display: none; }
        .seat-btn { 
            display: block; height: 40px; background: #1e293b; border-radius: 8px; 
            text-align: center; line-height: 40px; cursor: pointer; font-size: 13px;
        }
        .seat-chk:checked + .seat-btn { background: var(--accent); color: black; }
        .seat-btn.booked { background: #ef4444; opacity: 0.3; cursor: not-allowed; }
    </style>
</head>
<body>

    <div style="padding: 40px 8%;">
        <h1>AVAILABLE MATCHES</h1>
        <% 
            List<Match> matches = (List<Match>) session.getAttribute("matches");
            if (matches != null) {
                for (Match m : matches) {
        %>
            <div style="background:rgba(255,255,255,0.05); padding:25px; border-radius:20px; margin-bottom:15px; display:flex; justify-content:space-between; align-items:center;">
                <div>
                    <h2 style="margin:0;"><%= m.getTeam1() %> VS <%= m.getTeam2() %></h2> 
                    <p style="color:var(--accent); margin:5px 0;">📍 <%= m.getStadium() %></p>
                </div>
                <a href="viewUserStadium?matchId=<%= m.getId() %>" class="btn-login" style="text-decoration:none">BOOK TICKETS</a> 
            </div>
        <% } } %>
    </div>

    <div class="modal-overlay">
        <div class="modal-content">
            <a href="umatches.jsp" style="float:right; color:white; font-size:30px; text-decoration:none; margin-top:-10px;">&times;</a>
            <h2 style="text-align:center; color:var(--accent);"><%= request.getAttribute("stadiumName") %></h2> 
            
            <div class="stadium-wrap">
                <div class="ground-center"></div>
                <a href="viewUserStadium?matchId=<%= request.getAttribute("selectedMatchId") %>&standName=North" class="stand-link n">NORTH</a>
                <a href="viewUserStadium?matchId=<%= request.getAttribute("selectedMatchId") %>&standName=South" class="stand-link s">SOUTH</a>
                <a href="viewUserStadium?matchId=<%= request.getAttribute("selectedMatchId") %>&standName=East" class="stand-link e">EAST</a>
                <a href="viewUserStadium?matchId=<%= request.getAttribute("selectedMatchId") %>&standName=West" class="stand-link w">WEST</a>
            </div>

            <% 
                String filterStand = request.getParameter("standName"); 
                if (filterStand != null) { 
            %>
                <div style="border-top: 1px solid rgba(255,255,255,0.1); padding-top:20px;">
                    <h3 style="color:var(--accent);">SECTION: <%= filterStand %></h3>
                    <form action="bookSeats" method="POST" onsubmit="return validateSelection()"> 
                        <input type="hidden" name="matchId" value="<%= request.getAttribute("selectedMatchId") %>">
                        <input type="hidden" name="stadium" value="<%= request.getAttribute("stadiumName") %>"> 
                        <input type="hidden" name="stand" value="<%= filterStand %>">

                        <% 
                            List<StandInfo> stands = (List<StandInfo>) request.getAttribute("standData"); 
                            if (stands != null) {
                                for (StandInfo s : stands) {
                                    if (s.getStandName().equalsIgnoreCase(filterStand)) {
                        %>
                            <div class="seat-grid">
                                <% 
                                    for (int i = 1; i <= s.getCapacity(); i++) {
                                        boolean isBooked = s.getBookedSeats().contains(i); 
                                %>
                                    <div>
                                        <input type="checkbox" name="seatNumbers" value="<%= i %>" 
                                               id="seat_<%= i %>" class="seat-chk" 
                                               <%= isBooked ? "disabled" : "" %>>
                                        <label for="seat_<%= i %>" class="seat-btn <%= isBooked ? "booked" : "" %>">
                                            <%= i %>
                                        </label>
                                    </div>
                                <% } %>
                            </div>
                        <% } } } %>
                        <button type="submit" class="btn-login" style="width:100%; height:55px; margin-top:25px;">CONFIRM & VIEW TICKET</button>
                    </form>
                </div>
            <% } %>
        </div>
    </div>

    <script>
        function validateSelection() {
            const count = document.querySelectorAll('.seat-chk:checked').length;
            if (count === 0) { alert("Please select at least one seat."); return false; }
            if (count > 4) { alert("Maximum 4 tickets allowed."); return false; }
            return true;
        }
    </script>
</body>
</html>