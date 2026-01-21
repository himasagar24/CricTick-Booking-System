<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard | CricTick</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;700;900&display=swap" rel="stylesheet">
    <style>
        :root { --accent: #bef264; --bg: #020617; --card-bg: #0f172a; }
        
        body {
            background-color: var(--bg);
            color: white;
            margin: 0;
            font-family: 'Outfit', sans-serif;
            overflow-x: hidden;
        }

        .content-wrapper { padding: 40px 6%; }

        /* HERO SECTION */
        .welcome-box {
            background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
            padding: 60px;
            border-radius: 40px;
            border: 1px solid rgba(255,255,255,0.05);
            margin-bottom: 40px;
            position: relative;
        }

        .welcome-box h1 { font-size: 3.5rem; margin: 0; font-weight: 900; letter-spacing: -2px; }
        .welcome-box span { color: var(--accent); }
        .welcome-box p { color: #94a3b8; font-size: 1.2rem; margin-top: 15px; max-width: 600px; }

        /* CRICKET STATS GRID */
        .grid-layout {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 30px;
        }

        .section-header {
            font-size: 1.2rem;
            font-weight: 900;
            text-transform: uppercase;
            letter-spacing: 2px;
            color: var(--accent);
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .section-header::after { content: ""; flex: 1; height: 1px; background: rgba(255,255,255,0.1); }

        /* ANALYTICS CARDS */
        .info-card {
            background: var(--card-bg);
            border-radius: 24px;
            padding: 30px;
            border: 1px solid rgba(255,255,255,0.05);
            margin-bottom: 20px;
        }

        .match-preview {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px;
            background: rgba(255,255,255,0.02);
            border-radius: 15px;
            margin-top: 15px;
        }

        .team-logo { width: 50px; height: 50px; background: #1e293b; border-radius: 50%; display: flex; align-items: center; justify-content: center; font-weight: 900; }

        /* NEWS TICKER */
        .news-item {
            padding: 15px 0;
            border-bottom: 1px solid rgba(255,255,255,0.05);
        }
        .news-item:last-child { border: none; }
        .news-tag { color: var(--accent); font-size: 0.7rem; font-weight: 800; text-transform: uppercase; }
        .news-text { font-size: 0.95rem; margin-top: 5px; color: #cbd5e1; }

    </style>
</head>
<body>

    <%@ include file="nav.jsp" %>

    <div class="content-wrapper">
        
        <div class="welcome-box">
            <h1>Welcome back, <span>Champ!</span></h1>
            <p>The pitch is ready and the floodlights are on. From Chepauk to Wankhede, manage your tickets for the most anticipated Cricket fixtures of 2026.</p>
        </div>

      
    </div>

</body>
</html>