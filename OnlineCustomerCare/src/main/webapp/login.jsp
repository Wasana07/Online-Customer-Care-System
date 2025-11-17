<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Form </title>

<style>
body{
	background: url(image/cus.jpg);
	background-position: center;
	background-size: cover;
	min-height: 100vh;
	width: 100%;
}

.center{
	position: absolute;
	top: 50%;
	left: 50%;
	transform: translate(-50%, -50%);
	height:400px;
	width: 400px;
	background: white;
	border-radius: 10px;
	background: transparent;
	backdrop-filter: blur(15px);
}
.center h1{
	text-align: center;
	padding: 0 0 20px 0;
	border-bottom: 1px solid silver;
}

.center form{
	
	padding: 0 40px;
	box-sizing: border-box;
	}
	
form .text_field{
	position: relative;
	border-bottom: 2px;
	margin: 30px 0;

}

.text_field input{
	width: 100%;
	padding: 0 5px;
	height: 40px;
	font-size: 16px;
	border:none;
	background: none;
	outline: none;
	border-bottom: 3px solid white ;
}
.text_field label{
	
	position: absolute;
	top: 50%;
	left: 5px;
	color:white;
	transform: translateY(-50%);
	font-size: 16px;
	pointer-events: none;
	transition: .5s;
	
}
.text_field span::before{
	
	content: '';
	position: absolute;
	top: 40px;
	left: 0;
	width: 0%;
	height: 2px;
	transition: .5s;
	
}

.text_field input:focus ~ label,
.text_field input:valid ~ label{
	top: -5px;
	
}

.pass{
	margin: -5px 0 20px 5px;
	cursor: pointer;
	font-size:15px;
	color:black;
	
}

.pass a:hover{
	text-decoration: underline;
	color:black;
}
input[type="submit"]{
	width: 100%;
	height: 50px;
	border: 1px solid;
	background: rgb(0, 128, 255);
	border-radius: 25px;
	font-size: 18px;
	color: #e9f4fb;
	font-weight: 700;
	cursor: pointer;
	outline: none;
	
}
input[type="submit"]:hover{
	border-color:  rgb(0, 128, 255);
}
.signup_link{
	margin: 30px 0;
	text-align: center;
	font-size: 16px;
	color:black;
}

.signup_link a{
	color: #380aa2;
	text-decoration: underline;
}
.signup_link a:hover{
	text-decoration: underline;
	color: #0056b3 ;
}



:root{
    --main-color: #8e44ad;
    --black: #222;
    --white:#fff;
    --light-black:#777;
    --light-white:#fff9;
    --dark-dg:rgba(0,0,0, .7);
    --light-dg:#eee;
    --border: .1rem solid var(var(--black));
    --box-shadow: 0 .5rem 1rem rgba(0,0,0, .1);
    --text-shadow:0 .5rem 3rem rgba(0,0,0, .3);
}

*{
    font-family: 'Poppins', sans-serif;
    margin: 0;
    box-sizing: border-box;
    outline: none;
    border: none;
    text-decoration: none;
    text-transform: none;
    padding: 0;
    box-sizing: border-box;
}


html::-webkit-scrollbar
{
    width: 1rem;
}

html::-webkit-scrollbar-track
{
    background-color: #222;
}
html::-webkit-scrollbar-thumb
{
    background-color:black;
}



.btn
{
    display: inline-block;
    background: rgb(184, 184, 231);
    margin-top: 0rem;
    color: var(--white);
    font-size: 1.5rem;
    padding: 2rem 1rem;
    cursor: pointer;
}

.btn:hover
{
    background: var(--black);
}

.nav-container{
	background-color:#fff;
	display: flex;
	justify-content: space-between;
	overflow: hidden;
}

.right-side, .left-side{
	list-style-type: none;
}
.right-side li, .left-side li{
	display: inline-block;
}

.right-side li a, .left-side li a{
	text-decoration: none;
	display: block;
	width: 100%;
	height: 100%;
	font-size: 13px;
	color: #222;
	padding :14px 16px;
	font-weight: bold;
}

.right-side li a:hover, .left-side li a:hover{
	background-color: plum;
}

</style>
</head>
<body>
<nav class="nav-container">

	<ul class="right-side">
	<li><a href="Home.jsp">Home</a></li>
	<li><a href="Feedback_Insert.jsp">Feedback</a></li>
	<li><a href="Payment_Insert.jsp">Payment</a></li>
	
	
	
	</ul>
	
	<ul class="left-side">
	<li><a href="login.jsp">User Login</a></li>
	
	</ul>

</nav>



<div class="center">
<h1>User Login</h1>
<form action ="loginServlet" method="post">
    
    <div class="text_field">
         <input type ="text" name="uid" required> 
         <span></span>
         <label>User Name</label>
          </div>
          
          <div class="text_field">
          <input type="password" name="pass" required>
           <span></span>
         <label>password</label>
          </div>
          
          <div class="pass">
          <a href="pass">Forget Password</a>
         </div>
          
          <input type="submit" name="submit" value="login"><br><br>
    
          <div class="signup_link">Don't have an account?<a href="Registerinterface.jsp">Sign Up</a>
          </div>
          
    </form>
</div>
</body>
</html>