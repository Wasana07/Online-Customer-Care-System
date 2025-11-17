<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert Feedback</title>
</head>

<style> 
body {
	background:url("image/f1.jpg");
    
    background-size: cover;          
  background-repeat: no-repeat;   
  background-position: center;     
  background-attachment: fixed;  
   
   
    margin: 0;
    padding: 0;
    height: 100vh; 
    display: flex;
    justify-content: center;
    align-items: center;
    }
 h1 {
        text-align: center;
        color: #333;
        font-size:25px;
    }

    form {
        background-color: #fff;
        padding: 15px;
        border-radius: 10px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        max-width: 500px;
        width:90% ;
        margin:  20px auto;
        border:3px solid black;
        
        background: transparent;
	    backdrop-filter: blur(18px)
    }
   

    table {
        width: 100%;
    }

    td {
        padding: 8px ;
        
    }
    h3 {
    font-size:18px;
    margin:5px 0;
    }
   input[name="name"]::placeholder,
   input[name="email"]::placeholder {
    font-size: 14px;       /* Increase font size */
    letter-spacing: 0.5px; /* Optional: space out letters */
    color: #888;           /* Optional: change placeholder color */
    box-sizing: border-box; 
    padding:10px;
    height:50px;
    border-radius:6px;
   
}

    input[type="text"], textarea {
        width: 100%;
        padding: 4px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 16px;
    }
    
    .rating {
        display: flex;
        flex-direction: row-reverse;
        justify-content: flex-end;
    }

    .rating input {
        display: none;
    }

    .rating label {
        font-size: 48px;
        color: #a6a5ac;
        cursor: pointer;
        transition: color 0.3s;
    }

    .rating input:checked ~ label,
    .rating label:hover,
    .rating label:hover ~ label {
        color: gold;
    }

    input[type="submit"] {
        background-color: #007bff;
        color: white;
        padding: 10px 16px;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        margin-top: 20px;
        width: 50%;
        
        
    }

    input[type="submit"]:hover {
        background-color: #0056b3;
    }

</style>
<body>


   <form action="FeedbackInsert" method="post">
   <h1>Leave us your Feedback</h1>
     <table>
     
       <tr>
        <td> <h3>  User Name: </h3></td></tr>
        
        <tr>
          <td>  <input type="text" name="name" placeholder="Enter your name" required>   </td>
     </tr> 
      <tr>
      <td> <h3>Email: </h3> </td> </tr>
      <tr>
         <td>  <input type="text" name="email"  placeholder="Enter your email" required>  </td>
      </tr>
      <tr>
      
         <td> <h3><label>Enter your Feedback: </label> </h3></td> </tr>
         <tr>
           <td> <textarea name="description" rows="4" placeholder="Enter your feedback here..." required></textarea> </td>
      </tr>
      
       <tr>
           <td><h3>Rate Us Now!</h3> </td></tr>
           <tr>
            <td>
                <div class="rating">
                    <input type="radio" name="rating" value="5" id="star5"><label for="star5">★</label>
                    <input type="radio" name="rating" value="4" id="star4"><label for="star4">★</label>
                    <input type="radio" name="rating" value="3" id="star3"><label for="star3">★</label>
                    <input type="radio" name="rating" value="2" id="star2"><label for="star2">★</label>
                    <input type="radio" name="rating" value="1" id="star1"><label for="star1">★</label>
                </div>
            </td>
        </tr>
       
          </table>
         <div style="text-align:center;">
          <input type="Submit" value="Submit">
         </div>
    
   </form>
   
   <script>
  function validateForm(event) {
    const name = document.forms[0]["name"].value.trim();
    const email = document.forms[0]["email"].value.trim();
    const description = document.forms[0]["description"].value.trim();
    
    // Validate Name
    if (name.length < 4) {
        alert("Name must be at least 4 characters long.");
        event.preventDefault();
        return false;
    }
    // Validate Email
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    if (!emailRegex.test(email)) {
        alert("Please enter a valid email address.");
        event.preventDefault();
        return false;
    }
 // Validate Feedback
    if (description.length < 10) {
        alert("Feedback must be at least 10 characters long.");
        event.preventDefault();
        return false;
    }
    return true;
  }
  document.forms[0].addEventListener("submit", validateForm);


</script>
</body>
</html>