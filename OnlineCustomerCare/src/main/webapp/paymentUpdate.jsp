<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Payment</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background-color: #1b97b6;
    padding: 30px;
  }

  h1 {
    text-align: center;
    color: #333;
  }

  form {
    max-width: 600px;
    margin: 0 auto;
    background: white;
    padding: 30px;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
    background-color:#80a0a9;
  }

  table {
    width: 100%;
    border-collapse: collapse;
    
  }

  td {
    padding: 12px;
    vertical-align: top;
    font-weight: bold;
  }

  input[type="text"] {
    width: 100%;
    padding: 10px;
    border: 1px solid #ccc;
    border-radius: 5px;
    box-sizing: border-box;
  }

  input[type="submit"] {
    display: block;
    margin: 20px auto 0;
    background-color: #4CAF50;
    color: white;
    border: none;
    padding: 12px 25px;
    border-radius: 5px;
    font-size: 16px;
    cursor: pointer;
  }

  input[type="submit"]:hover {
    background-color: #45a049;
  }
</style>

</head>
<body>
<%
 String id = request.getParameter("id");
 String name = request.getParameter("name");
 String email = request.getParameter("email");
 String phoneNumber = request.getParameter("phoneNumber");
 String paymentAmount = request.getParameter("paymentAmount");
%>

 <form action="PaymentUpdate" method="post">
 
  <h1>Update your Payment</h1>
     <table>
     
     <tr>
         <td>ID: </td>
         <td><input type="text" name="id"  value="<%= id%>" readonly></td>
      </tr> 
      
       <tr>
         <td>User Name: </td>
         <td><input type="text" name="name"  value="<%= name%>" required></td>
      </tr> 
      <tr>
          <td>Email: </td>
         <td><input type="text" name="email" value="<%= email%>" required></td>
      </tr>
       <tr>
         <td>Phone Number: </td>
         <td><input type="text" name="phoneNumber"  value="<%= phoneNumber%>" required></td>
      </tr> 
       <tr>
         <td>Payment Amount </td>
         <td><input type="text" name="paymentAmount"  value="<%= paymentAmount%>" required></td>
      </tr> 
</table>
     <input type="Submit" value="Update">
</form>

</body>
</html>