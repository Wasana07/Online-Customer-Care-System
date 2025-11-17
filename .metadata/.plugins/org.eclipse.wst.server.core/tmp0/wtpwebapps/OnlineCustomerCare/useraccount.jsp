<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
     <%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>
<link rel="stylesheet" href="useraccount.css">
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
	<li><a href="logout">logout</a></li>
	<li><a href="logout">${name}</a></li>
	</ul>

</nav>

<div class="create">

     
 <h2>Customer Profile</h2>
	<div class="form-box">

 <table>
	
	<tr>
		<td>ID :</td>
		<td>${cus.id}</td>
		
	</tr>
	<tr>
		<td>Name :</td>
		<td>${cus.name}</td>
	</tr>
	<tr>
		<td>Email :</td>
		<td>${cus.email}</td>
	</tr>
	<tr>
		<td>Phone :</td>
		<td>${cus.phone}</td>
	</tr>
	<tr>
		<td>User Name :</td>
		<td>${cus.userName}</td>
	</tr>
	
	<tr>
		<td>Password :</td>
		<td>${cus.password}</td>
	</tr>

	
	</table>
	</div>
	</div>
	
    <div class ="action-buttons">
	<a href="updatecustomer.jsp?id=${cus.id}&name=${cus.name}&email=${cus.email}&phone=${cus.phone}&username=${cus.userName}&password=${cus.password}"> 
     <button class="btn update">Update</button> 
     </a>
     
     
    
     
     <!-- delete customer account_-->
     <c:url value="deletecustomer.jsp" var="cusdelete" >
	<c:param name="id" value="${cus.id}"/>
	<c:param name="name" value="${cus.name}"/>
	<c:param name="email" value="${cus.email}"/>
	<c:param name="phone" value="${cus.phone}"/>
	<c:param name="uname" value="${cus.userName}"/>
	<c:param name="pass" value="${cus.password}"/>
	
	</c:url>
	<div class="button">
	<a href="${cusdelete}">
	<button class="btn delete">Delete</button>
	</a>
	</div>
	</div>

</body>
</html>