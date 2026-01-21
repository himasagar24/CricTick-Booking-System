<%@page import="com.DTO.Tournament"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Assign Tournaments | CricTick Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;700;900&display=swap" rel="stylesheet">
    <style>
        :root { --accent: #bef264; --bg: #020617; --card-bg: rgba(255, 255, 255, 0.03); }
        body { background-color: var(--bg); color: white; font-family: 'Outfit', sans-serif; margin: 0; overflow-x: hidden; }
        
        .ok { display: flex; }
        .asidea { width: 280px; position: fixed; top: 0; left: 0; height: 100vh; z-index: 100; }
        
        .content { 
            margin-left: 300px; 
            padding: 60px 5%; 
            width: 100%;
        }

        .tour-grid { 
            display: grid; 
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); 
            gap: 25px; 
        }

        .tlink { text-decoration: none; color: inherit; display: block; }

        .tour-card {
            background: var(--card-bg);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 24px;
            padding: 25px;
            display: flex;
            align-items: center;
            gap: 20px;
            transition: 0.3s cubic-bezier(0.4, 0, 0.2, 1);
        }

        .tour-card:hover {
            border-color: var(--accent);
            background: rgba(190, 242, 100, 0.05);
            transform: translateY(-8px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.4);
        }

        .tour-card img {
            height: 80px;
            width: 80px;
            object-fit: contain;
        }

        .tour-info h2 {
            margin: 0 0 8px 0;
            font-size: 1.3rem;
            font-weight: 900;
            text-transform: uppercase;
            color: white;
        }

        .date-text {
            color: #94a3b8;
            font-size: 0.8rem;
            font-weight: 600;
        }

        .add-label {
            margin-top: 12px;
            font-size: 0.75rem;
            font-weight: 800;
            color: var(--accent);
            letter-spacing: 1px;
        }
    </style>
</head>
<body>
    <div class="ok">
        <div class="asidea"><%@ include file="Anav.jsp" %></div>

        <div class="content">
            <h1 style="font-size: 2.5rem; font-weight: 900; margin-bottom: 10px;">ASSIGN TOURNAMENTS</h1>
            <p style="color: #94a3b8; margin-bottom: 40px;">Select a championship to schedule new matches.</p>

            <div class="tour-grid">
                <%
                List<Tournament> T_list = (List<Tournament>) session.getAttribute("T_list");
                if (T_list != null && !T_list.isEmpty()) {
                    for (Tournament t : T_list) {
                        String img;
                        if (t.getT_Name().equalsIgnoreCase("odi world cup")) img = "odi.png";
                        else if (t.getT_Name().equalsIgnoreCase("t20 world cup")) img = "T20.png";
                        else img = "ipll.jpg";
                %>
                <a href="addmatch.jsp?tid=<%=t.getT_ID()%>" class="tlink">
                    <div class="tour-card">
                        <img src="<%=request.getContextPath()%>/<%=img%>">
                        <div class="tour-info">
                            <h2><%=t.getT_Name()%></h2>
                            <div class="date-text"><%=t.getT_startdate()%></div>
                            <div class="add-label">+ ASSIGN MATCHES</div>
                        </div>
                    </div>
                </a>
                <% } } %>
            </div>
        </div>
    </div>
</body>
</html>