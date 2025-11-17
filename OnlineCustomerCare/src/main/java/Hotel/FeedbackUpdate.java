package Hotel;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;


@WebServlet("/FeedbackUpdate")
public class FeedbackUpdate extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
  }	

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id=request.getParameter("id");
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String description=request.getParameter("description");
		
		boolean isTrue;
		isTrue =FeedbackController.updatedata(id, name, email, description);
            if(isTrue==true) {
			
			List<FeedbackModel> feedbackDetails=FeedbackController.getById(id);
			request.setAttribute("feedbackDetails", feedbackDetails);
			
			String alertMessage="Data Update Successful";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='GetAllFeedback' </script>");
			}
		else {
			RequestDispatcher dis2 =request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request,response);
		}
	}

}
