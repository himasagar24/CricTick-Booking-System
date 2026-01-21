<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.DTO.Tournament, java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tournaments | CricTick</title>
    <%-- Including your global navigation bar --%>
    <%@ include file="nav.jsp" %>
    
    <%-- Importing Google Fonts for a sporty look --%>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;700;900&display=swap" rel="stylesheet">
    
    <style>
        :root {
            --bg-dark: #020617;
            --accent-green: #bef264;
            --card-bg: rgba(255, 255, 255, 0.03);
            --border-color: rgba(255, 255, 255, 0.1);
        }

        body {
            background-color: var(--bg-dark);
            color: white;
            font-family: 'Outfit', sans-serif;
            margin: 0;
            overflow-x: hidden;
        }

        /* Hero Header Section */
        .hero-section {
            padding: 80px 10% 40px;
            text-align: center;
            background: radial-gradient(circle at top right, rgba(190, 242, 100, 0.08), transparent);
        }

        .hero-section h1 {
            font-size: 3.5rem;
            font-weight: 900;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: -1px;
        }

        .hero-section p {
            color: #94a3b8;
            font-size: 1.1rem;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Tournament Grid */
        .t-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 25px;
            padding: 40px 10%;
        }

        /* Individual Card Design */
        .t-card {
            background: var(--card-bg);
            backdrop-filter: blur(12px);
            border: 1px solid var(--border-color);
            border-radius: 28px;
            padding: 35px;
            text-decoration: none;
            color: white;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .t-card:hover {
            transform: translateY(-10px);
            border-color: var(--accent-green);
            background: rgba(190, 242, 100, 0.05);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
        }

        .status-badge {
            align-self: flex-start;
            background: #1e293b;
            color: var(--accent-green);
            padding: 6px 14px;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 800;
            letter-spacing: 1px;
            border: 1px solid rgba(190, 242, 100, 0.2);
        }

        .t-name {
            font-size: 1.8rem;
            font-weight: 900;
            margin: 20px 0 10px;
            line-height: 1.2;
        }

        .t-date-box {
            display: flex;
            align-items: center;
            gap: 10px;
            color: #94a3b8;
            font-size: 0.95rem;
            margin-top: auto;
        }

        .calendar-icon {
            color: var(--accent-green);
            font-size: 1.1rem;
        }

        /* Decorative Background element */
        .card-accent {
            position: absolute;
            top: -20px;
            right: -20px;
            width: 100px;
            height: 100px;
            background: var(--accent-green);
            filter: blur(60px);
            opacity: 0.05;
            pointer-events: none;
        }
    </style>
</head>
<body>

    <div class="content-wrapper">
        <header class="hero-section">
            <h1>Championships</h1>
            <p>Pick your league, find your match, and experience the thrill of the stadium live.</p>
        </header>

        <section class="t-grid">
            <% 
                // Using Request attribute to loop through Tournament DTOs
                List<Tournament> tourList = (List<Tournament>) request.getAttribute("tournaments");
                
                // Formatter for a clean, user-friendly date (e.g., 01 May, 2026)
                SimpleDateFormat userFriendly = new SimpleDateFormat("dd MMM, yyyy");

                if (tourList != null && !tourList.isEmpty()) {
                    for (Tournament t : tourList) {
                        // Formatting raw start and end dates from your DB
                        String start = userFriendly.format(t.getT_startdate());
                        String end = userFriendly.format(t.getT_end_date());
            %>
                <a href="getMatch?t_id=<%= t.getT_ID() %>" class="t-card">
                    <div class="card-accent"></div>
                    
                    <span class="status-badge">
                        <%= t.getT_status() %>
                    </span>
                    
                    <div class="t-name">
                        <%= t.getT_Name() %>
                    </div>
                    
                    <div class="t-date-box">
                        <span class="calendar-icon">📅</span>
                        <span><%= start %> &mdash; <%= end %></span>
                    </div>
                </a>
            <% 
                    } 
                } else { 
            %>
                <div style="grid-column: 1 / -1; text-align: center; padding: 50px; background: rgba(255,255,255,0.02); border-radius: 20px;">
                    <h3 style="color: #94a3b8;">No tournaments currently active.</h3>
                    <p>Check back soon for new ticket releases!</p>
                </div>
            <% } %>
        </section>
    </div>

</body>
</html>