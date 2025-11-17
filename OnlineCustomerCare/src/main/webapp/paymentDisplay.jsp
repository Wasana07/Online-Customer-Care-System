<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Display payment details</title>
<style>
  body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #e3f2fd, #bbdefb);
    padding: 30px;
  }

  h2 {
    text-align: center;
    color: #0d47a1;
  }

  table {
    margin: 0 auto;
    border-collapse: collapse;
    width: 50%;
    background-color: #fff;
    box-shadow: 0 0 10px rgba(0,0,0,0.1);
    border-radius: 8px;
    overflow: hidden;
    align:center;
  }

  td {
    padding: 15px;
    border-bottom: 1px solid #ddd;
    font-size: 16px;
  }

  tr:last-child td {
    border-bottom: none;
  }

  .button-group {
    text-align: center;
    margin-top: 20px;
  }

  .button-group button {
    background-color: #0d47a1;
    color: white;
    border: none;
    padding: 10px 25px;
    margin: 5px;
    border-radius: 5px;
    cursor: pointer;
    font-size: 15px;
    transition: background-color 0.3s ease;
  }

  .button-group button:hover {
    background-color: #1565c0;
  }

  .button-group a {
    text-decoration: none;
  }

  form {
    display: inline;
  }
</style>
</head>
<body>
<div class="create">
  <h2>Payment Details</h2>
   
 <table >
	
	<tr>
		<td>Payment ID:</td>
		<td>${payment.id}</td>
			
	</tr>
	<tr>
		<td>  User Name: </td>
		<td>${payment.name}</td>
	</tr>
	
	<tr>
		<td>Email:</td>
		<td>${payment.email}</td>
	</tr>
	<tr>
		<td> phoneNumber:</td>
		<td>${payment.phoneNumber}</td>
	</tr>
	
	<tr>
		<td> Payment Amount:</td>
		<td>${payment.paymentAmount}</td>
	</tr>
	
	
	</table>
	
	 <!-- catch customer details -->
     
   <div class="button-group">
    <a href="paymentUpdate.jsp?id=${payment.id}&name=${payment.name}&email=${payment.email}&phoneNumber=${payment.phoneNumber}&paymentAmount=${payment.paymentAmount}">
              <button type="button"> Update </button>
          </a>
          <form action="PaymentDelete "  method="post" >
     <input type="hidden" name="id" value="${payment.id}" />
      <button> Delete </button>
      </form>
      </div>
      </div>

</body>
</html>