package com.Customer;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/UpdateCustomerServlet")
public class UpdateCustomerServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("cusid");
		String name = request.getParameter("name");
		String email =request.getParameter("email");
		String phone = request.getParameter("phone");
		String userName = request.getParameter("userName");
		String password = request.getParameter("pass");
		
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

		 if (!phone.matches(phonePattern)) {
			 alertAndBack(response, "Phone number must be exactly 10 digits.");
			 return;
		  }

		 if (!userName.matches(usernamePattern)) {
			 alertAndBack(response, "Username must be 5–15 characters (letters, digits, or underscores).");
			 return;
		  }

		  if (!password.matches(passwordPattern)) {
			   alertAndBack(response,"Password must include at least one uppercase letter, one lowercase letter, one digit, and be at least 6 characters.");
				return;
		   }

		boolean isTrue;
		isTrue=CustomerDBUtil.updatecustomer(id, name, email, phone, userName, password);
		
		if(isTrue==true) {
			
			List<Customer> cusDetails=CustomerDBUtil.getCustomerDetails(id);
			request.setAttribute("cusDetails", cusDetails);
			
			String alertMessage="Data Update Successful";
			response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='login.jsp'</script>");
			
		}else {
			
			RequestDispatcher dis=request.getRequestDispatcher("unsuccess.jsp");
			dis.forward(request, response);
		}
		
	}
	
	private void alertAndBack(HttpServletResponse response, String msg) throws IOException {
		response.setContentType("text/html");
		response.getWriter().println("<script>alert('" + msg + "'); window.history.back();</script>");
	}
	

}
