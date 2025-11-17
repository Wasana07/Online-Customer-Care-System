<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert payment details</title>
<style>
    body {
    background:url("image/cu.jpg");
        
    
    
    margin: 0;
    padding: 0;
    height: 100vh; 
    display: flex;
    justify-content: center;
    align-items: center;
    background-size:cover;}

    form {
        background-color: #adb3b6;
        padding: 30px 40px;
        border-radius: 10px;
        box-shadow: 0px 4px 15px rgba(0, 0, 0, 0.1);
        width: 400px;
    }

    h1 {
        text-align: center;
        color: #333;
        margin-bottom: 30px;
    }

    h3 {
        margin: 10px 0 5px;
        color: #444;
        font-size: 16px;
    }

    input[type="text"],
    input[type="email"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 5px;
        font-size: 14px;
        transition: border-color 0.3s;
    }

    input[type="text"]:focus,
    input[type="email"]:focus {
        border-color: #007bff;
        outline: none;
    }
    table {
    width: 100%;
    max-width: 600px;
  }

    input[type="submit"] {
        background-color: #007bff;
        color: white;
        border: none;
        padding: 12px 20px;
        border-radius: 5px;
        font-size: 16px;
        width: 100%;
        cursor: pointer;
        transition: background-color 0.3s;
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }
</style>
</head>
<body>

 <form action="PaymentInsert" method="post">
   <h1>Insert your payment Details</h1>
     <table>
     
       <tr>
        <td> <h3>  Name </h3></td></tr>
        
        <tr>
          <td>  <input type="text" name="name" placeholder="Enter your name" required>   </td>
     </tr> 
      <tr>
      <td> <h3>Email </h3> </td> </tr>
      <tr>
         <td>  <input type="email" name="email"  placeholder="Enter your email" required>  </td>
      </tr>
       <tr>
      <td> <h3>Phone Number </h3> </td> </tr>
      <tr>
         <td>  <input type="text" name="phoneNumber"  placeholder="Enter your Phone Number" required>  </td>
      </tr>
      
       <tr>
      <td> <h3>Payment Amount </h3> </td> </tr>
      <tr>
         <td>  <input type="text" name="paymentAmount"  placeholder="Enter your Payment Amount" required>  </td>
      </tr>
       </table>
         <div style="text-align:center;">
          <input type="Submit" value="Submit">
         </div>
    </form>
    <script>
    function validateForm(event) {
        const email = document.forms[0]["email"].value.trim();
        const phoneNumber = document.forms[0]["phoneNumber"].value.trim();
        
     // Validate Email
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            alert("Please enter a valid email address.");
            event.preventDefault();
            return false;
        }
        // Validate Phone Number (exactly 10 digits)
        const phoneRegex = /^\d{10}$/;
        if (!phoneRegex.test(phoneNumber)) {
            alert("Please enter a valid 10-digit phone number.");
            event.preventDefault();
            return false;
        }

        return true;
    }
    document.forms[0].addEventListener("submit", validateForm);

    </script>
     

</body>
</html>