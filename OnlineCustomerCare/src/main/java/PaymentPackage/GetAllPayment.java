package PaymentPackage;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;


@WebServlet("/GetAllPayment")
public class GetAllPayment extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
             
		      PaymentModel payment=(PaymentModel) request.getSession().getAttribute("payment");
			
			if(payment != null) {
				//Forward user data to useraccount.jsp
				request.setAttribute("payment",payment);
				request.getRequestDispatcher("paymentDisplay.jsp").forward(request, response);
			}else {
				//Handle case where customer is not logged in
				response.sendRedirect("Payment_Insert.jsp");
			}
		
	}

}
