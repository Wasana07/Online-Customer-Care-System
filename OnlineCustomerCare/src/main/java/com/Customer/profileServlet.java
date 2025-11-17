package com.Customer;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/profileServlet")
public class profileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		processRequest(request,response);
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		processRequest(request,response);
	}
	
	protected void processRequest(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//Retrieve Customer details from session
		Customer cus=(Customer) request.getSession().getAttribute("cus");
		
		if(cus != null) {
			//Forward user data to useraccount.jsp
			request.setAttribute("cus",cus);
			request.getRequestDispatcher("useraccount.jsp").forward(request, response);
		}else {
			//Handle case where customer is not logged in
			response.sendRedirect("login.jsp");
		}
	}

}
