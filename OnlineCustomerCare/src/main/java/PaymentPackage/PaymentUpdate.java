package PaymentPackage;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/PaymentUpdate")
public class PaymentUpdate extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id=request.getParameter("id");
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String phoneNumber=request.getParameter("phoneNumber");
		String paymentAmount=request.getParameter("paymentAmount");
		
		boolean isTrue;
		isTrue =PaymentController.updatedata(id, name, email, phoneNumber,paymentAmount);
            if(isTrue==true) {
			
			List<PaymentModel> paymentDetails=PaymentController.getById(id);
			request.setAttribute("paymentDetails", paymentDetails);
			
			String alertMessage="Data Update Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='GetAllPayment' </script>");
			}
		else {
			RequestDispatcher dis2 =request.getRequestDispatcher("paymentWrong.jsp");
			dis2.forward(request,response);
		}
	}

}
