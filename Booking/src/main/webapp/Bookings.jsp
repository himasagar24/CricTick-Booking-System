<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.DTO.SeatInfo" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Tickets | CricTick</title>
    <%@ include file="nav.jsp" %>
    
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;700;900&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --accent: #bef264;
            --bg: #020617;
            --card: rgba(255, 255, 255, 0.03);
        }

        body {
            background-color: var(--bg);
            color: white;
            font-family: 'Outfit', sans-serif;
            margin: 0;
        }

        .container { padding: 40px 8%; }

        .ticket-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 25px;
            margin-top: 30px;
        }

        .ticket-card {
            background: var(--card);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-left: 5px solid var(--accent);
            border-radius: 20px;
            padding: 25px;
            display: flex;
            flex-direction: column;
            gap: 15px;
            transition: 0.3s ease;
        }

        .ticket-card:hover {
            border-color: var(--accent);
            background: rgba(190, 242, 100, 0.05);
        }

        .match-title {
            font-size: 1.4rem;
            font-weight: 900;
            text-transform: uppercase;
            color: white;
        }

        .ticket-details {
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-top: 1px dashed rgba(255, 255, 255, 0.1);
            padding-top: 15px;
        }

        .label {
            color: #94a3b8;
            font-size: 0.75rem;
            text-transform: uppercase;
            font-weight: 700;
        }

        .value {
            font-size: 1.1rem;
            font-weight: 700;
            color: var(--accent);
        }

        .status-badge {
            background: rgba(190, 242, 100, 0.1);
            color: var(--accent);
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 0.7rem;
            font-weight: 800;
            text-transform: uppercase;
        }
    </style>
</head>
<body>

    <div class="container">
        <h1 style="font-size: 2.5rem; font-weight: 900; margin-bottom: 10px;">MY BOOKINGS</h1>
        <p style="color: #94a3b8; margin-bottom: 40px;">Manage and view your upcoming match tickets.</p>

        <div class="ticket-grid">
            <%
                List<SeatInfo> tickets = (List<SeatInfo>) request.getAttribute("userTickets");
                if (tickets != null && !tickets.isEmpty()) {
                    for (SeatInfo t : tickets) {
            %>
                <div class="ticket-card">
                    <div style="display: flex; justify-content: space-between; align-items: flex-start;">
                        <div class="match-title"><%= t.getMatchName() %></div>
                        <div class="status-badge">Confirmed</div>
                    </div>

                    <div class="ticket-details">
                        <div>
                            <div class="label">Stand</div>
                            <div class="value"><%= t.getStandName() %></div>
                        </div>
                        <div style="text-align: right;">
                            <div class="label">Seat Number</div>
                            <div class="value" style="font-size: 1.5rem;"><%= t.getSeatNumber() %></div>
                        </div>
                    </div>

                    <div style="background: rgba(255,255,255,0.02); padding: 10px; border-radius: 10px; font-size: 0.8rem; text-align: center; color: #64748b;">
                        Price: 500 INR | Entry: Gate A
                    </div>
                </div>
            <%
                    }
                } else {
            %>
                <div style="grid-column: 1 / -1; text-align: center; padding: 100px 0;">
                    <div style="font-size: 1.5rem; color: #64748b; margin-bottom: 20px;">No bookings found yet.</div>
                    <a href="getTournaments" class="btn-login" style="text-decoration: none; padding: 15px 40px;">Browse Tournaments</a>
                </div>
            <%
                }
            %>
        </div>
    </div>

</body>
</html>