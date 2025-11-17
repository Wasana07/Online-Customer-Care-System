<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Sign up</title>
<style>

 *{
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: "popins,san-serif";
	text-transform: none;
  }
    
body{
	background: url(image/cus.jpg);
	background-position: center;
	background-size: cover;
	min-height: 100vh;
	width: 100%;
}
    .container{
	display: flex;
	justify-content: center;
	align-items: center;
	min-height: 100vh;
	}
    .signup-form {
      position: relative;
      padding: 30px;
      border-radius: 20px;
      border: 2px solid rgba(255,255,255,0.5);
      backdrop-filter: blur(15px);
      box-shadow: 0 0 10px rgba(0,0,0,0.1);
      width: 400px;
	  height: 550px;
	  
	  
    }
    .signup-form h2 {
      text-align: center;
      margin-bottom: 30px;
      font-size:30px;
      
     
    }
  
    
    .signup-form input[type="text"],
    .signup-form input[type="email"],
    .signup-form input[type="password"],
    .signup-form input[type="tel"] {
      background: transparent;
      background-color: white;
      width: 100%;
      padding: 10px;
      margin:8px 0;
      border: 3px solid white;
      border-radius: 15px;
      font-size:18px;
    }
    input::placeholder{
	color: black;
	}
	
    .signup-form button {
      width: 90%;
      padding: 10px;
      font-size:16px;
      background-color:#007bff;
      color: white;
      border: none;
      border-radius: 15px;
      cursor: pointer;
      margin-top:20px;
      margin-left:20px;
     
      
    }
    .signup-form button:hover {
      background-color:#0056b3;
    }
    .login-link {
      text-align: center;
      margin-top: 15px;
      font-size: 16px;
      color:white;
     
    }
    .login-link a {
      color: blue;
      text-decoration: none;
    }
    .login-link a:hover {
      text-decoration: underline;
    }
    
</style>
</head>
<body>
<div  class="container" >
	<div class="signup-form">
	<form action="CustomerInsert" method="post" >
	
	
	<h2>Sign Up</h2>
	
	
	<div class="input-box">
	<input type="text" name="Name" placeholder="Name" required title="Only letters and spaces, at least 2 characters">
	</div>
	
	<div class="input-box">
	<input type="email" name="Email" placeholder="Email" required>
	</div>
	
	<div class="input-box">
	<input type="tel" name="phone" placeholder="Phone number" required title="Phone number must be exactly 10 digits">
	</div>
	
	<div class="input-box">
	
	<input type="text" name="ui" placeholder="User Name" required title="5–15 letters, digits, or underscores">
	</div>
	
	<div class="input-box">
	
	<input type="password" name="ps" placeholder="Password" required title="Password must include uppercase, lowercase, digit, and be at least 6 characters">
	</div>
	
	<div class="button">
	<button type="submit">Sign UP</button>
	</div>
	
	
	
    </form>
    <div class="login-link">Already have an account? <a href="login.jsp">Login here </a>
    </div>
	

	</div>
</div>


</body>
</html>