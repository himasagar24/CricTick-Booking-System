<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <style>
    
    *{
    padding:0;
    margin:0;
    }
        .container{
            height: 350px;
            width: 300px;
            border: 4px solid rgb(181, 181, 242);
            background-color: white;
            color: #5B2D8B;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            padding-left: 20px;
            border-radius: 10px;
            font-size: 22px;
            margin-left:450px;
            margin-top:80px;
        }
        .container h2{
            margin-top: 5px;
            margin-left: 80px;
            margin-bottom: 10px;
            font-size: 35px;
            font-family:inherit;
        }
        .container input{
            height: 22px;
            margin-left: 10px;
            border: 3px solid rgb(181, 181, 242);
            border-radius: 5px;
            width:267px;
            font-size:20px;
            padding-top:5px;
            margin-top:10px;


        }
       .container button{
        margin-left: 100px;
        padding: 8px 20px;
        margin-top: 10px;
        	margin-bottom:10px;
        border: 3px solid rgb(181, 181, 242);
        border-radius: 7px;
        background-color: #5B2D8B;
        color: white;
        font-size:20px;
		}
        .container button:hover{
        margin-left: 100px;
        padding: 8px 20px;
        margin-top: 10px;
        	margin-bottom:10px;
        border: 3px solid rgb(181, 181, 242);
        border-radius: 7px;
        background-color:white ;
        color: #5B2D8B;
        font-size:20px;
        }
        #ok{
        background:linear-gradient(135deg,#e0e7ff,#f3f4f6);
        height:100vh;
        }
        form *{
        padding-bottom:10px;
        }


       
    </style>
</head>
<body>

	<div id="ok">
		<%@ include file="nav.jsp" %>
    <div class="container">
        <form action="login" method="post">
           <h2>Login</h1>
            Email<br>
            <input type="text" name="email" required><br>
            Password
            <br>
            <input type="password" name="pass" required><br>
            <button>Login</button><br>
           <h5 style="color:black;"> Don't have account <a href="signup.jsp">Sign Up</a></h5>
        </form>
    </div>
	
	</div>

</body>
</html>