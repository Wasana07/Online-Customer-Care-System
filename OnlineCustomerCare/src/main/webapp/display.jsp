<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Display Details</title>
</head>
<style>

body {
	background:url("image/feedback.jpg");
    
   
    
    margin: 0;
    padding: 0;
    height: 100vh; 
    display: flex;
    justify-content: center;
    align-items: center;
    background-size:cover;
}


 .create {
        background-color: #76bee8;
        padding: 30px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
        max-width: 700px;
        width: 90%;
    }
    h2 {
        text-align: center;
        color: solid black;
        margin-bottom: 20px;
        font-size:30px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 20px;
        background-color: #fff;
        border: 1px solid #ccc;
         
    }
    table tr td:first-child {
    font-weight: bold;
    font-size: 18px;
    color: #333;
}

    table td {
        padding: 12px;
        border: 1px solid #ccc;
        font-size: 16px;
       
    }
     .button-group {
        display: flex;
        justify-content: center;
        gap: 20px;
        margin-top: 20px;
        width: 100%;
        
        
    }

    .button-group button {
        padding: 10px 32px;
        border: none;
        border-radius: 8px;
        font-size: 18px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    .button-group a button {
        background-color: #007bff;
        color: white;
    }

    .button-group a button:hover {
        background-color: #0056b3;
    }

    .button-group form button {
        background-color: #dc3545;
        color: white;
    }

    .button-group form button:hover {
        background-color: #c82333;
    }
</style>

<body>
        
        <div class="create">
       <h2>Customer Feedback</h2>
	   <div class="form-box"> 
        
      
	   

     <table >
	
	<tr>
		<td>Feedback ID:</td>
		<td>${feedback.id}</td>
			
	</tr>
	<tr>
		<td>  User Name: </td>
		<td>${feedback.name}</td>
	</tr>
	
	<tr>
		<td>Feedback Email:</td>
		<td>${feedback.email}</td>
	</tr>
	<tr>
		<td>Feedback description:</td>
		<td>${feedback.description}</td>
	</tr>
	
	
	
	</table>
	</div>
	
	
     
     <!-- catch customer details -->
     
   <div class="button-group">
    <a href="Update.jsp?id=${feedback.id}&name=${feedback.name}&email=${feedback.email}&description=${feedback.description}">
              <button type="button"> Update </button>
          </a>
     
 <form action="FeedbackDelete "  method="post" >
     <input type="hidden" name="id" value="${feedback.id}" />
      <button> Delete </button>
           </form>
           </div>
        </div>
      
  </body>
 </html>