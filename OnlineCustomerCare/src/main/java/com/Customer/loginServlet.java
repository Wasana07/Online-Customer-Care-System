package com.Customer;

import java.io.IOException;
import java.util.List;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



//This servlet handles user login requests
@WebServlet("/loginServlet")

public class loginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// Get form parameters from login.jsp
		String userName=request.getParameter("uid");
		String password=request.getParameter("pass");
		
		try {
			   
			    List<Customer>cusDetails=CustomerDBUtil.loginValidate(userName, password);
			    if(cusDetails !=null && !cusDetails.isEmpty()) {
			    // Get the first customer from the list
				Customer C1=cusDetails.get(0); 
				
				request.getSession().setAttribute("cus", C1);
			    request.getSession().setAttribute("name", C1.getName());  
			    response.sendRedirect("profileServlet");
			}
			else {
				String alertMessage="Invalid Credential,please try again";
				response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='login.jsp'</script>");
				
			}
			
			
		    }catch(Exception e) {
			e.printStackTrace();
		      }
		
	
	}

}
