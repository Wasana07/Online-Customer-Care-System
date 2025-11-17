<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Customer</title>
<link rel="stylesheet" href="updatecustomer.css">
</head>
<body>

   <%  
    String id = request.getParameter("id");
	String name = request.getParameter("name");
	String email = request.getParameter("email");
	String phone = request.getParameter("phone");
	String userName = request.getParameter("username");
	String password = request.getParameter("password");
   %>
   
   <div class="container">
   <div class="form-box">
   
   <form action="UpdateCustomerServlet" method="post">
   <h1>Customer Update Account</h1>
   <div class="input-box">
   Customer id<input type="text" placeholder="Cudstomer ID" name="cusid" value="<%= id%>"readonly> <br>
   </div>
   
   <div class="input-box">
    Name<input type="text" placeholder="Name" name="name" value="<%= name%>" pattern="[A-Za-z ]{2,}" required title="Only letters and spaces, at least 2 characters"><br>
   </div>
   
   <div class="input-box">
   Email<input type="email" placeholder="Email" name="email" value="<%= email%>"><br>
   </div>
   
   <div class="input-box">
   Phone<input type="tel" placeholder="Phone" name="phone" value="<%= phone%>" pattern="[0-9]{10}" required  title="Phone number must be exactly 10 digits"><br>
   </div>
   
   <div class="input-box">
   UserName<input type="text" placeholder="User Name" name="userName" value="<%= userName%>" required  pattern="^[a-zA-Z0-9_]{5,15}$" title="5–15 letters, digits, or underscores"><br>
   </div>
   
   <div class="input-box">
   Password<input type="password" placeholder="Password" name="pass" value="<%= password%>" required  pattern="(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z]).{6,}" title="Password must include uppercase, lowercase, digit, and be at least 6 characters"><br>
   </div>
   
   <div class="button">
   <input type="submit" class="btn" name="btn" value="Update My Data"><br>
   </div>
   
   </form>
   </div>
   </div>

</body>
</html>