package PaymentPackage;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;


@WebServlet("/PaymentInsert")
public class PaymentInsert extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name =request.getParameter("name");
		String email =request.getParameter("email");
		String phoneNumber =request.getParameter("phoneNumber");
		String paymentAmount =request.getParameter("paymentAmount");
		
		boolean isTrue =PaymentController.insertdata(name, email, phoneNumber,paymentAmount);
		
		if (isTrue) {
			
			// Get the latest inserted payment (or use getById if you store the ID)
						List<PaymentModel> all = PaymentController.getAllPayment();
						PaymentModel latest = all.get(all.size() - 1); // naive approach 
						request.getSession().setAttribute("payment", latest);

						// Redirect to servlet that shows display.jsp
						response.sendRedirect("GetAllPayment");
					} else {
						response.sendRedirect("Payment_Insert.jsp?error=1");
					}
				}
		
		
			
	}


