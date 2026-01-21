<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Stadium Management | CricTick Admin</title>
<link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;700;900&display=swap" rel="stylesheet">
<style>
    :root { 
        --accent: #bef264; 
        --bg: #020617; 
        --card-bg: #0f172a;
    }

    body { 
        background-color: var(--bg); 
        color: white; 
        font-family: 'Outfit', sans-serif; 
        margin: 0; 
        overflow: hidden; /* Prevent body scroll */
    }

    .ok { display: flex; }

    /* Sidebar container matching your structure */
    .asidea {
        width: 300px;
        height: 100vh;
        position: fixed;
        top: 0;
        left: 0;
        background: #0f172a;
        z-index: 100;
        border-right: 1px solid rgba(255,255,255,0.05);
    }

    /* Main Content with working Overflow-Y */
    .content {
        margin-left: 310px; 
        padding: 40px;
        width: calc(100% - 310px);
        height: 100vh;
        overflow-y: auto; 
        box-sizing: border-box;
    }

    /* Modernized Stadium Card */
    .stadium-card {
        background: var(--card-bg);
        border: 1px solid rgba(255, 255, 255, 0.1);
        border-radius: 35px;
        padding: 45px;
        text-align: center;
        max-width: 500px;
        margin: 40px auto;
        box-shadow: 0 25px 60px rgba(0,0,0,0.5);
    }

    .stadium-card h2 {
        font-size: 2.5rem;
        font-weight: 900;
        color: var(--accent);
        margin: 0;
        text-transform: uppercase;
    }

    .view-btn {
        margin-top: 30px;
        background: var(--accent);
        color: black;
        border: none;
        padding: 15px 40px;
        border-radius: 12px;
        font-weight: 900;
        font-size: 1.1rem;
        cursor: pointer;
        transition: 0.3s;
    }

    /* MODAL POPUP - Adjusted to prevent being stuck */
    .modal {
        display: none;
        position: fixed;
        inset: 0;
        background: rgba(2, 6, 23, 0.95);
        z-index: 5000;
        backdrop-filter: blur(12px);
    }

    .modal-box {
        width: 90%;
        max-width: 550px; /* Reduced to fit screen better */
        background: #1e1b4b;
        margin: 2vh auto; /* Small margin to avoid sticking to top/bottom */
        border-radius: 35px;
        padding: 25px;
        position: relative;
        border: 1px solid rgba(190, 242, 100, 0.3);
        max-height: 95vh; /* Ensure it stays within screen height */
        overflow-y: auto;
    }

    .close {
        position: absolute;
        right: 25px;
        top: 15px;
        font-size: 30px;
        color: #94a3b8;
        cursor: pointer;
    }

    /* SCALED CIRCULAR STADIUM VISUALS */
    .stadium-wrap {
        width: 340px; /* Reduced from 400px to fit completely */
        height: 340px;
        margin: 20px auto;
        position: relative;
    }

    .stadium-ring {
        width: 100%; height: 100%;
        border: 10px solid #334155;
        border-radius: 50%;
        position: relative;
    }

    .ground {
        width: 160px; height: 160px; /* Scaled down */
        background: radial-gradient(circle, #065f46 0%, #064e3b 100%);
        border-radius: 50%;
        border: 4px solid #10b981;
        position: absolute;
        top: 50%; left: 50%;
        transform: translate(-50%, -50%);
    }

    .stand {
        position: absolute;
        background: #1e293b;
        color: white;
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        font-weight: 800;
        border-radius: 12px;
        font-size: 13px; /* Slightly smaller text */
        border: 2px solid rgba(255,255,255,0.05);
    }

    /* Re-mapped positions for scaled wrap */
    .stand.north { width: 190px; height: 45px; top: 15px; left: 75px; }
    .stand.south { width: 190px; height: 45px; bottom: 15px; left: 75px; }
    .stand.west  { width: 45px; height: 160px; left: 10px; top: 90px; }
    .stand.east  { width: 45px; height: 160px; right: 10px; top: 90px; }
    
    .stand span { font-size: 9px; opacity: 0.8; }
</style>
</head>

<body>

    <%@ include file="Anav.jsp" %>

    <div class="ok">

        <div class="content">
            <h1 style="font-weight: 900; font-size: 2.8rem; margin: 0;">Stadiums</h1>
            <p style="color: #94a3b8; font-weight: 600; margin-bottom: 40px;">Manage venue configurations and stand capacities.</p>

            <div class="stadium-card">
                <h2>Chepauk</h2>
                <p>Chennai, India</p>
                <button class="view-btn" onclick="openStadium()">Open Seating Plan</button>
            </div>
        </div>
    </div>

    <div id="stadiumPopup" class="modal">
        <div class="modal-box">
            <span class="close" onclick="closeStadium()">&times;</span>
            <h2 style="text-align:center; color: var(--accent); margin: 0; font-size: 2.2rem; font-weight: 900;">M.A. CHIDAMBARAM</h2>
            <p style="text-align:center; color: #94a3b8; font-weight: 700; text-transform: uppercase; letter-spacing: 2px; font-size: 0.8rem;">Stadium Layout</p>

            <div class="stadium-wrap">
                <div class="stadium-ring">
                    <div class="stand north">NORTH <span>60 Seats</span></div>
                    <div class="stand south">SOUTH <span>60 Seats</span></div>
                    <div class="stand west">WEST <span>40</span></div>
                    <div class="stand east">EAST <span>40</span></div>
                    <div class="ground"></div>
                </div>
            </div>
            
            <div style="text-align: center; color: #64748b; font-size: 0.8rem; font-weight: 700;">
                Review stand allocations before publishing matches.
            </div>
        </div>
    </div>

    <script>
        function openStadium() { document.getElementById("stadiumPopup").style.display = "block"; }
        function closeStadium() { document.getElementById("stadiumPopup").style.display = "none"; }
        
        window.onclick = function(event) {
            let modal = document.getElementById("stadiumPopup");
            if (event.target == modal) { modal.style.display = "none"; }
        }
    </script>

</body>
</html>