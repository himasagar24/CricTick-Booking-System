<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Tournament | CricTick Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;700;900&display=swap" rel="stylesheet">
    <style>
        :root { --accent: #bef264; --bg: #020617; --card-bg: #0f172a; }
        body { background-color: var(--bg); color: white; font-family: 'Outfit', sans-serif; margin: 0; }
        
        .content { margin-left: 300px; padding: 60px 5%; display: flex; justify-content: center; }
        
        .form-card { 
            background: var(--card-bg); 
            border: 1px solid rgba(255,255,255,0.05); 
            border-radius: 30px; 
            padding: 50px; 
            width: 100%; 
            max-width: 600px; 
            box-shadow: 0 25px 50px rgba(0,0,0,0.5); 
        }

        .input-group { margin-bottom: 25px; }
        label { display: block; font-size: 0.8rem; color: #94a3b8; margin-bottom: 8px; font-weight: 700; text-transform: uppercase; }
        
        input, select { 
            width: 100%; 
            padding: 15px; 
            background: rgba(255,255,255,0.03); 
            border: 1px solid rgba(255,255,255,0.1); 
            border-radius: 12px; 
            color: white; 
            font-family: 'Outfit'; 
            font-size: 1rem; 
            box-sizing: border-box;
        }

        .btn-submit { 
            width: 100%; 
            padding: 18px; 
            background: var(--accent); 
            color: black; 
            border: none; 
            border-radius: 12px; 
            font-weight: 900; 
            cursor: pointer; 
            margin-top: 20px; 
            transition: 0.3s; 
        }
        .btn-submit:hover { transform: translateY(-3px); box-shadow: 0 10px 20px rgba(190, 242, 100, 0.3); }
    </style>
</head>
<body>
    <%@ include file="Anav.jsp" %>
    <div class="content">
        <div class="form-card">
            <h1 style="color: var(--accent); margin-top: 0; font-weight: 900; text-transform: uppercase;">New Tournament</h1>
            <form action="insertTour" method="POST">
                <div class="input-group">
                    <label>Tournament Name</label>
                    <input type="text" name="tname" placeholder="e.g., IPL 2026" required>
                </div>
                
                <div style="display: flex; gap: 20px; margin-bottom: 25px;">
                    <div style="flex: 1;">
                        <label>Start Date</label>
                        <input type="date" name="tstart" required>
                    </div>
                    <div style="flex: 1;">
                        <label>End Date</label>
                        <input type="date" name="tend" required>
                    </div>
                </div>

                <div class="input-group">
                    <label>Initial Status</label>
                    <select name="tstatus">
                        <option value="Upcoming">Upcoming</option>
                        <option value="Ongoing">Ongoing</option>
                    </select>
                </div>

                <button type="submit" class="btn-submit">PUBLISH TOURNAMENT</button>
            </form>
        </div>
    </div>
</body>
</html>