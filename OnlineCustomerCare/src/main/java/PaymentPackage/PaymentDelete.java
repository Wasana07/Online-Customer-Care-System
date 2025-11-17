package PaymentPackage;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/PaymentDelete")
public class PaymentDelete extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
   
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		boolean isTrue;
		
		isTrue =PaymentController.deletedata(id);
		if(isTrue == true) {
		  String alertMessage ="Data Delete Successful";
		  response.getWriter().println("<script>alert('"+alertMessage+"');"+"window.location.href='Home.jsp'; </script>");
	}
	else {
		List<PaymentModel> paymentDetails = PaymentController.getById(id);
		request.setAttribute("paymentDetails", paymentDetails);
		
		RequestDispatcher dispacher = request.getRequestDispatcher("paymentWrong.jsp");
		dispacher.forward(request, response);
	}
		
	}
	}


