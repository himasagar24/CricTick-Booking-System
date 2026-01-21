<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.DTO.Tournament" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Tournament List | CricTick Admin</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;700;900&display=swap" rel="stylesheet">
    <style>
        :root { --accent: #bef264; --bg: #020617; --card-bg: #0f172a; }
        body { background-color: var(--bg); color: white; font-family: 'Outfit', sans-serif; margin: 0; overflow: hidden; }
        
        .ok { display: flex; }
        
        /* Sidebar container */
        .asidea { 
            width: 300px; 
            height: 100vh; 
            position: fixed; 
            top: 0; 
            left: 0; 
            background: #0f172a; 
            border-right: 1px solid rgba(255,255,255,0.05); 
            z-index: 100;
        }

        /* Content area with fixed overflow */
        .content { 
            margin-left: 310px; 
            padding: 40px; 
            width: calc(100% - 310px); 
            height: 100vh; 
            overflow-y: auto; 
            box-sizing: border-box; 
        }

        .table-container { 
            background: var(--card-bg); 
            border: 1px solid rgba(255, 255, 255, 0.05); 
            border-radius: 24px; 
            overflow: hidden; 
            box-shadow: 0 20px 40px rgba(0,0,0,0.4); 
        }

        table { width: 100%; border-collapse: collapse; }
        th { background: #1e1b4b; color: var(--accent); text-align: left; padding: 20px; font-size: 0.8rem; text-transform: uppercase; }
        td { padding: 20px; border-bottom: 1px solid rgba(255, 255, 255, 0.03); font-weight: 600; font-size: 0.95rem; }
        
        .status-badge { 
            padding: 5px 12px; 
            border-radius: 8px; 
            font-size: 0.75rem; 
            font-weight: 800; 
            background: rgba(190, 242, 100, 0.1); 
            color: var(--accent); 
        }

        .btn-create { 
            background: var(--accent); 
            color: black; 
            padding: 12px 25px; 
            border-radius: 12px; 
            font-weight: 800; 
            text-decoration: none; 
            float: right; 
        }
    </style>
</head>
<body>
    <div class="ok">
        <div class="asidea"><%@ include file="Anav.jsp" %></div>

        <div class="content">
            <div style="margin-bottom: 30px; overflow: hidden;">
                <a href="addtour.jsp" class="btn-create">+ CREATE TOURNAMENT</a>
                <h1 style="font-weight: 900; font-size: 2.8rem; margin: 0;">Tournaments</h1>
                <p style="color: #94a3b8; font-weight: 600;">Overview of all scheduled championships.</p>
            </div>

            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>Tournament Name</th>
                            <th>Start Date</th>
                            <th>End Date</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            List<Tournament> list = (List<Tournament>) session.getAttribute("T_list");
                            if(list != null && !list.isEmpty()) {
                                for(Tournament t : list) {
                        %>
                        <tr>
                            <td style="color: white; font-weight: 900;"><%= t.getT_Name().toUpperCase() %></td>
                            <td style="color: #94a3b8;"><%= t.getT_startdate() %></td>
                            <td style="color: #94a3b8;"><%= t.getT_end_date() %></td>
                            <td><span class="status-badge"><%= t.getT_status() %></span></td>
                        </tr>
                        <% 
                                } 
                            } else { 
                        %>
                        <tr>
                            <td colspan="4" style="text-align: center; padding: 60px; color: #64748b;">No tournaments found.</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</body>
</html>