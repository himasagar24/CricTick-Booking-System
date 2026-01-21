<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Document</title>
<style>
.aside {
	height: 82vh;
	width: 300px;
	/*              margin-left: 10px;
 */ /*  background-color: white;  */
	border-radius: 10px;
	/*   margin-top:20px; */
}

.aside a {
	display: block;
	text-decoration: none;
	background-color: transparent;
}

.item {
	height: 11vh;
	width: 270px;
	border: 1px solid black;
	border-radius: 10px;
	text-align: center;
	font-size: 30px;
	display: flex;
	justify-content: center;
	align-items: center;
	margin: 10px 10px;
	background-color: #5B2D8B;
	color: white;
}

.ok1 {
	margin-top: 15px;
}
</style>
</head>
<body>




	<div class="aside">
		<a href="login.jsp">
			<div class="item ok1">Dashboard</div>
		</a> <a href="matches">
			<div class="item">Matches</div>
		</a> <a href="tourlist.jsp">
			<div class="item">Tournaments</div>
		</a> <a href="Stadium.jsp">
			<div class="item">Stadiums</div>
		</a> <a href="addtour.jsp">
			<div class="item">Add Tournaments</div>
		</a> <a href="asigntour.jsp">
			<div class="item">Assign Tournaments</div>
		</a>


	</div>
</body>
</html>