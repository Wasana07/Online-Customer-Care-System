<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Feedback</title>
<style>
 body {
        background: url("image/feedback.jpg");
        background-size: cover;
        margin: 0;
        padding: 0;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        font-family: Arial, sans-serif;
    }

    .form-container {
        background-color: #76bee8;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
        max-width: 600px;
        width: 90%;
    }

    h1 {
        text-align: center;
        color: #333;
        margin-bottom: 25px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    td {
        padding: 10px;
        font-size: 16px;
    }

    td:first-child {
        font-weight: bold;
        font-size: 18px;
        color: #333;
        width: 35%;
    }

    input[type="text"],
    input[type="email"],
    textarea {
        width: 100%;
        padding: 10px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 15px;
        box-sizing: border-box;
        resize: vertical;
    }

    input[readonly] {
        background-color: #f0f0f0;
    }

    input[type="submit"] {
        display: block;
        margin: 20px auto 0 auto;
        padding: 12px 25px;
        font-size: 16px;
        background-color: #28a745;
        color: white;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    input[type="submit"]:hover {
        background-color: #218838;
    }
</style>
</head>
<body>
<%
 String id = request.getParameter("id");
 String name = request.getParameter("name");
 String email = request.getParameter("email");
 String description = request.getParameter("description");
%>
<div class="form-container">
 <form action="FeedbackUpdate" method="post">
 
  <h1>Update your Feedback</h1>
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
         <td><input type="email" name="email" value="<%= email%>" required></td>
      </tr>
      <tr>
          <td>Enter your Feedback: </td>
         <td><textarea name="description"  rows="4" cols="50" required><%= description %></textarea></td>
         
      </tr>
      
       
          </table>
         
        

         <input type="Submit" value="Update">
         
    
   </form>

  </div>
</body>
</html>