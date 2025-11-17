package Hotel;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;



@WebServlet("/GetAllFeedback")
public class GetAllFeedback extends HttpServlet {
	private static final long serialVersionUID = 1L;
  
  

protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
      
      FeedbackModel feedback=(FeedbackModel) request.getSession().getAttribute("feedback");
	
	if(feedback != null) {
		//Forward user data to useraccount.jsp
		request.setAttribute("feedback",feedback); 
		request.getRequestDispatcher("display.jsp").forward(request, response);
	}else {
		//Handle case where customer is not logged in
		response.sendRedirect("Feedback_Insert.jsp");
	}
}

}