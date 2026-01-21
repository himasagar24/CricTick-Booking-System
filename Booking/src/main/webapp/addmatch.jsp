<%@page import="com.DTO.Tournament"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Match | CricTick Admin</title>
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
        overflow-x: hidden;
    }

    .ok { display: flex; }

    .asidea {
        width: 280px;
        position: fixed;
        top: 0;
        left: 0;
        height: 100vh;
        z-index: 100;
    }

    .content {
        margin-left: 300px;
        padding: 60px 5%;
        width: 100%;
        display: flex;
        flex-direction: column;
        align-items: center;
    }

    .form-card {
        background: var(--card-bg);
        border: 1px solid rgba(255, 255, 255, 0.05);
        border-radius: 30px;
        padding: 50px;
        width: 100%;
        max-width: 800px;
        box-shadow: 0 25px 50px rgba(0,0,0,0.5);
    }

    .form-header {
        text-align: center;
        margin-bottom: 40px;
    }

    .form-header h1 {
        font-size: 3rem;
        font-weight: 900;
        color: var(--accent);
        margin: 0;
        text-transform: uppercase;
        letter-spacing: -1px;
    }

    .tid-badge {
        display: inline-block;
        background: rgba(190, 242, 100, 0.1);
        color: var(--accent);
        padding: 6px 16px;
        border-radius: 20px;
        font-size: 0.85rem;
        font-weight: 800;
        margin-top: 15px;
        border: 1px solid rgba(190, 242, 100, 0.2);
    }

    .input-row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 30px;
        margin-bottom: 25px;
    }

    .input-group {
        display: flex;
        flex-direction: column;
        gap: 10px;
    }

    label {
        font-size: 0.85rem;
        color: #94a3b8;
        font-weight: 700;
        text-transform: uppercase;
        letter-spacing: 1px;
    }

    input, select {
        width: 100%;
        padding: 16px;
        background: rgba(255,255,255,0.03);
        border: 1px solid rgba(255,255,255,0.1);
        border-radius: 15px;
        color: white;
        font-family: 'Outfit';
        font-size: 1rem;
        box-sizing: border-box;
        transition: all 0.3s ease;
    }

    input:focus, select:focus {
        outline: none;
        border-color: var(--accent);
        background: rgba(190, 242, 100, 0.05);
        box-shadow: 0 0 15px rgba(190, 242, 100, 0.1);
    }

    .btn-submit {
        width: 100%;
        padding: 20px;
        background: var(--accent);
        color: black;
        border: none;
        border-radius: 15px;
        font-weight: 900;
        font-size: 1.2rem;
        cursor: pointer;
        transition: 0.3s;
        text-transform: uppercase;
        margin-top: 20px;
    }

    .btn-submit:hover {
        transform: translateY(-4px);
        box-shadow: 0 15px 30px rgba(190, 242, 100, 0.3);
    }

    option { background: #1e1b4b; color: white; }
</style>
</head>
<body>
    <div class="ok">
        <div class="asidea"><%@ include file="Anav.jsp"%></div>
        
        <div class="content">
            <div class="form-card">
                <div class="form-header">
                    <h1>Add New Match</h1>
                    <% String tid = request.getParameter("tid"); %>
                    <div class="tid-badge">TOURNAMENT ID: <%= tid %></div>
                </div>

                <form action="addmatch" method="post">
                    <input type="hidden" name="tid1" value="<%= tid %>">
                    
                    <div class="input-group" style="margin-bottom: 25px;">
                        <label>Team 1 Name</label>
                        <input type="text" name="t1name" placeholder="e.g., Chennai Super Kings" required>
                    </div>

                    <div class="input-group" style="margin-bottom: 25px;">
                        <label>Team 2 Name</label>
                        <input type="text" name="t2name" placeholder="e.g., Mumbai Indians" required>
                    </div>

                    <div class="input-row">
                        <div class="input-group">
                            <label>Match Date & Time</label> 
                            <input type="datetime-local" name="mstart" required>
                        </div>

                        <div class="input-group">
                            <label>Select Stadium</label> 
                            <select name="stadium" required>
                                <option value="" disabled selected>-- Choose Stadium --</option>
                                <option value="chepauk">Chepauk</option>
                                <option value="chinna swamy">Chinna Swamy</option>
                            </select>
                        </div>
                    </div>
                    
                    <button type="submit" class="btn-submit">Publish Fixture</button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>