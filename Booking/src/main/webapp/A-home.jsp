<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard | CricTick Admin Control</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;700;900&display=swap" rel="stylesheet">
    <style>
        :root { --accent: #bef264; --bg: #020617; --card-bg: #0f172a; }
        
        body { 
            background-color: var(--bg); 
            color: white; 
            font-family: 'Outfit', sans-serif; 
            margin: 0; 
            overflow: hidden; 
        }

        .ok { display: flex; }

        .asidea {
            width: 300px;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            z-index: 100;
        }

        .content { 
            margin-left: 310px; 
            padding: 40px; 
            width: calc(100% - 310px); 
            height: 100vh; 
            overflow-y: auto; 
            box-sizing: border-box; 
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-top: 40px;
        }

        .info-card {
            background: var(--card-bg);
            border: 1px solid rgba(255,255,255,0.05);
            padding: 30px;
            border-radius: 24px;
            transition: 0.3s;
        }

        .info-card:hover { border-color: var(--accent); transform: translateY(-5px); }

        .info-card h3 { color: var(--accent); margin-top: 0; text-transform: uppercase; font-size: 0.9rem; }
        .info-card p { color: #94a3b8; line-height: 1.6; font-size: 0.95rem; }

        .live-indicator {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(190, 242, 100, 0.1);
            color: var(--accent);
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 800;
            font-size: 0.75rem;
            margin-bottom: 20px;
        }

        .dot { width: 8px; height: 8px; background: var(--accent); border-radius: 50%; animation: blink 1.5s infinite; }
        @keyframes blink { 0% { opacity: 1; } 50% { opacity: 0.3; } 100% { opacity: 1; } }
    </style>
</head>
<body>

    <%@ include file="Anav.jsp" %>

    <div class="ok">
<%--         <div class="asidea"><%@ include file="aside.jsp" %></div>
 --%>
        <div class="content">
            <div class="live-indicator">
                <div class="dot"></div> SYSTEM ONLINE
            </div>

            <h1 style="font-size: 3.5rem; font-weight: 900; margin: 0; letter-spacing: -2px;">
                CRICKTICK <span style="color: var(--accent);">ADMIN</span>
            </h1>
            <p style="color: #94a3b8; font-weight: 600; font-size: 1.2rem; margin-top: 10px;">
                Control Center for Match Scheduling & Stadium Management.
            </p>

            <div class="info-grid">
                <div class="info-card">
                    <h3>Match Operations</h3>
                    <p>Schedule high-stakes fixtures like India vs Pakistan at Chepauk. Manage team assignments and real-time date verification.</p>
                </div>

                <div class="info-card">
                    <h3>Stadium Intelligence</h3>
                    <p>Current configuration active for <b>M.A. Chidambaram Stadium</b>. North and South stands optimized for 60-seat bulk admin booking.</p>
                </div>

                <div class="info-card">
                    <h3>Tournament Insights</h3>
                    <p>The T20 World Cup remains the highest-traffic event for CricTick. Ensure all Tournament IDs are correctly linked before publishing.</p>
                </div>
            </div>

                    </div>
    </div>

</body>
</html>