<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete</title>
<link rel="stylesheet" href="deletecustomer.css">
</head>
<body>

<%
		String id = request.getParameter("id");
		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String userName = request.getParameter("uname");
		String password = request.getParameter("pass");
	
	%>
	
<div  class="container" >
	<div class="form-box">

<form action="DeleteCustomerServlet" method ="post">
<h1>Customer Account Delete</h1>

	<div class="input-box">
	<input type="text"  name="cusid" placeholder="Customer ID" value="<%= id%>" readonly><br>
	 
     </div>
     
    <div class="input-box">
	<input type="text"  name="name" placeholder="Name" value="<%= name%>"readonly><br>
	
     </div>
     
     <div class="input-box">
	<input type="text"  name="email" placeholder="Email" value="<%= email%>"readonly><br>
	
     </div>
	
	<div class="input-box">
	<input type="text"  name="phone" placeholder="Phone" value="<%= phone%>"readonly><br>
	
     </div>
     
     <div class="input-box">
	<input type="text"  name="uname" placeholder="Username" value="<%= userName%>"readonly><br>
	
     </div>
     

	<div class="button">
	<input type="submit" class="btn" name="submit" value="Delete My Account"><br>
	</div>
	
	
	</form>
</div>
</div>
</body>
</html>