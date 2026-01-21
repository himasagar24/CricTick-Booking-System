<%@page import="com.DTO.StandInfo"%>
<%@page import="com.DTO.Match"%>
<%@page import="java.util.List"%>
<%@page import="java.time.format.DateTimeFormatter"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Match Control | CricTick</title>
    <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@400;700;900&display=swap" rel="stylesheet">
    <style>
        :root { --accent: #bef264; --bg: #020617; --card-bg: #0f172a; }
        body { background-color: var(--bg); color: white; font-family: 'Outfit', sans-serif; margin: 0; overflow: hidden; }
        
        .ok { display: flex; }
        .asidea { width: 300px; height: 100vh; position: fixed; background: #0f172a; z-index: 100; border-right: 1px solid rgba(255,255,255,0.05); }
        
        .content { 
            margin-left: 310px; padding: 40px; width: calc(100% - 310px); 
            height: 100vh; overflow-y: auto; box-sizing: border-box; 
        }

        .match-table { width: 100%; border-collapse: collapse; background: var(--card-bg); border-radius: 20px; overflow: hidden; box-shadow: 0 20px 40px rgba(0,0,0,0.4); }
        .match-table th { background: #1e1b4b; color: var(--accent); padding: 20px; text-align: left; font-size: 0.8rem; text-transform: uppercase; }
        .match-table td { padding: 20px; border-bottom: 1px solid rgba(255,255,255,0.03); font-weight: 600; }
        
        .view-btn { background: var(--accent); color: black; border: none; padding: 10px 20px; border-radius: 10px; font-weight: 800; cursor: pointer; transition: 0.3s; }
        .view-btn:hover { transform: translateY(-3px); box-shadow: 0 10px 20px rgba(190, 242, 100, 0.2); }

        .modal { display: none; position: fixed; inset: 0; background: rgba(0,0,0,0.9); z-index: 5000; backdrop-filter: blur(10px); }
        .modal-box { 
            width: 90%; max-width: 580px; background: #1e1b4b; margin: 3vh auto; 
            border-radius: 35px; padding: 30px; position: relative; border: 1px solid var(--accent);
            max-height: 94vh; overflow-y: auto;
        }
        .close { position: absolute; right: 25px; top: 15px; font-size: 30px; color: #94a3b8; cursor: pointer; }

        .stadium-wrap { width: 320px; height: 320px; margin: 20px auto; position: relative; }
        .stadium-ring { width: 100%; height: 100%; border: 12px solid #334155; border-radius: 50%; position: relative; }
        .ground { width: 150px; height: 150px; background: #064e3b; border-radius: 50%; border: 4px solid #10b981; position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%); }
        
        .stand { 
            position: absolute; background: #1e293b; color: white; display: flex; 
            align-items: center; justify-content: center; font-weight: 800; border-radius: 10px; 
            cursor: pointer; transition: 0.3s; border: 1px solid rgba(255,255,255,0.1);
        }
        .stand:hover { background: var(--accent); color: black; }
        .stand.north { width: 200px; height: 45px; top: 15px; left: 60px; }
        .stand.south { width: 200px; height: 45px; bottom: 15px; left: 60px; }
        .stand.west  { width: 45px; height: 160px; left: 10px; top: 80px; }
        .stand.east  { width: 45px; height: 160px; right: 10px; top: 80px; }

        .seats { display: grid; grid-template-columns: repeat(10, 1fr); gap: 10px; margin-top: 25px; }
        .seat { 
            aspect-ratio: 1; border-radius: 8px; font-size: 11px; font-weight: 800;
            display: flex; align-items: center; justify-content: center; 
        }
        .seat.available { background: #1e293b; cursor: pointer; border: 1px solid rgba(255,255,255,0.1); }
        .seat.booked { background: #450a0a; color: #f87171; cursor: not-allowed; }
        .seat.selected { background: var(--accent); color: black; box-shadow: 0 0 15px var(--accent); }
    </style>
</head>
<body>

<%@ include file="Anav.jsp" %>
<div class="ok">
<%--     <div class="asidea"><%@ include file="aside.jsp" %></div>
 --%>
    <div class="content">
        <%
        List<Match> matches = (List<Match>) session.getAttribute("matches");
        DateTimeFormatter df = DateTimeFormatter.ofPattern("dd MMM yyyy");
        DateTimeFormatter tf = DateTimeFormatter.ofPattern("hh:mm a");

        List<StandInfo> standData = (List<StandInfo>) request.getAttribute("standData");
        String stadiumName = (String) request.getAttribute("stadiumName");
        %>

        <h1 style="font-weight: 900; font-size: 2.5rem; margin-bottom: 30px;">Admin Bulk Booking</h1>
        
        <table class="match-table">
            <thead>
                <tr>
                    <th>Fixture</th><th>Date & Time</th><th>Stadium</th><th>Action</th>
                </tr>
            </thead>
            <tbody>
                <% if (matches != null) { for (Match m : matches) { %>
                <tr>
                    <td style="color: white; font-weight: 800;"><%=m.getTeam1()%> <span style="color:var(--accent)">VS</span> <%=m.getTeam2()%></td>
                    <td style="color: #94a3b8;"><%=m.getDate().format(df)%><br><%=m.getDate().format(tf)%></td>
                    <td><%=m.getStadium()%></td>
                    <td>
                        <button class="view-btn" onclick="location.href='viewStadium?matchId=<%=m.getId()%>'">MANAGE SEATS</button>
                    </td>
                </tr>
                <% }} %>
            </tbody>
        </table>
    </div>
</div>

<div id="stadiumPopup" class="modal">
    <div class="modal-box">
        <span class="close" onclick="closeStadium()">✖</span>
        <h2 style="text-align:center; color: var(--accent); margin: 0;"><%=stadiumName%></h2>
        <div class="stadium-wrap">
            <div class="stadium-ring">
                <div class="stand north" onclick="openSeats('North')">North</div>
                <div class="stand south" onclick="openSeats('South')">South</div>
                <div class="stand west"  onclick="openSeats('West')">West</div>
                <div class="stand east"  onclick="openSeats('East')">East</div>
                <div class="ground"></div>
            </div>
        </div>
    </div>
</div>

<div id="seatPopup" class="modal">
    <div class="modal-box">
        <form action="bookSeatsAdmin" method="post" id="seatForm">
            <input type="hidden" name="matchId" value="<%= request.getParameter("matchId") %>">
            <input type="hidden" name="stadium" value="<%=stadiumName%>">
            <input type="hidden" name="stand" id="standInput">

            <span class="close" onclick="closeSeats()">✖</span>
            <h2 id="seatTitle" style="text-align:center; color: var(--accent); margin-bottom: 10px;"></h2>
            <p style="text-align:center; color: #94a3b8; font-size: 0.8rem;">Click to select multiple seats for bulk admin booking</p>

            <div class="seats" id="seatGrid"></div>

            <button type="submit" style="width:100%; background:var(--accent); color:black; padding:18px; border:none; border-radius:15px; font-weight:900; margin-top:30px; cursor:pointer;">
                CONFIRM ADMIN BOOKING
            </button>
        </form>
    </div>
</div>

<script>
var standData = [];
<% if (standData != null) { for (StandInfo s : standData) { %>
standData.push({
  name: "<%= s.getStandName() %>",
  capacity: <%= s.getCapacity() %>,
  booked: <%= s.getBookedSeats().toString() %>
});
<% } } %>;

let selectedSeats = [];

function openSeats(name){
  selectedSeats=[];
  document.getElementById("standInput").value=name;
  const stand = standData.find(s => s.name.toLowerCase()===name.toLowerCase());
  if(!stand) return;

  document.getElementById("seatTitle").innerText=name + " Stand";
  const grid=document.getElementById("seatGrid");
  grid.innerHTML="";

  for(let i=1;i<=stand.capacity;i++){
    const d=document.createElement("div");
    d.innerText=i;
    d.className="seat";
    if(stand.booked.includes(i)){
      d.classList.add("booked");
    }else{
      d.classList.add("available");
      d.onclick=()=>{
        d.classList.toggle("selected");
        if(d.classList.contains("selected")) selectedSeats.push(i);
        else selectedSeats=selectedSeats.filter(x=>x!==i);
      };
    }
    grid.appendChild(d);
  }
  document.getElementById("seatPopup").style.display="block";
}

document.getElementById("seatForm").onsubmit=function(){
  selectedSeats.forEach(s=>{
    const i=document.createElement("input");
    i.type="hidden"; i.name="seatNumbers"; i.value=s;
    this.appendChild(i);
  });
};

function closeSeats(){ document.getElementById("seatPopup").style.display="none"; }
function closeStadium(){ document.getElementById("stadiumPopup").style.display="none"; }
</script>

<% if (standData != null) { %>
<script>document.getElementById("stadiumPopup").style.display="block";</script>
<% } %>

</body>
</html>