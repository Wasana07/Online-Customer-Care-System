package com.Customer;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/CustomerInsert")
public class CustomerInsert extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name = request.getParameter("Name");
		String email =request.getParameter("Email");
		String phone = request.getParameter("phone");
		String userName = request.getParameter("ui");
		String password = request.getParameter("ps");
		
		
		 // Validation patterns
		String namePattern = "^[A-Za-z ]{2,}$";
        String emailPattern = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$";
        String phonePattern = "\\d{10}";
        String usernamePattern = "^[a-zA-Z0-9_]{5,15}$";
        String passwordPattern = "^(?=.*[0-9])(?=.*[a-z])(?=.*[A-Z]).{6,}$";
        
        if (!name.matches(namePattern)) {
			alertAndBack(response, "Name must contain only letters and spaces (min 2 characters).");
			return;
		}
        
        if (!email.matches(emailPattern)) {
            alertAndBack(response, "Invalid email format.");
            return;
        }
        
     // Phone number: 10 digits
        if (!phone.matches(phonePattern)) {
            alertAndBack(response, "Phone number must be exactly 10 digits.");
            return;
        }
       
     // User name: 5–15 characters, letters, numbers, _
        if (!userName.matches(usernamePattern)) {
            alertAndBack(response, "Username must be 5-15 characters (letters, digits, underscores).");
            return;
        }
        
     // Password: at least 6 characters, 1 upper case, 1 lower case, 1 digit
        if (!password.matches(passwordPattern)) {
            alertAndBack(response, "Password must include at least one uppercase letter, one lowercase letter, one digit, and be at least 6 characters.");
            return;
        }
        
		boolean isTrue;
         isTrue = CustomerDBUtil.insertcustomer(name, email, phone, userName, password);//a
		
		if(isTrue == true) {
			String alertMessage="Register Successful";
			response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='login.jsp'</script>");
			
		}
		
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("unsuccess.jsp");
			dis2.forward(request, response);
		}
	}
	// Method to show alert and return to previous page
	 private void alertAndBack(HttpServletResponse response, String msg) throws IOException {
	        response.setContentType("text/html");
	        response.getWriter().println("<script>alert('" + msg + "'); window.history.back();</script>");
	    }

}
