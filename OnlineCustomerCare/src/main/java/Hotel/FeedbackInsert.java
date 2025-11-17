package Hotel;


import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/FeedbackInsert")
public class FeedbackInsert extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
   
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String description=request.getParameter("description");
		
		boolean isTrue;
		
		isTrue =FeedbackController.insertdata(name, email, description);
		
		if(isTrue) {
			
			// Get the latest inserted feedback (or use getById if you store the ID)
						List<FeedbackModel> all = FeedbackController.getAllFeedback();
						FeedbackModel latest = all.get(all.size() - 1); // naive approach
						request.getSession().setAttribute("feedback", latest);

						// Redirect to servlet that shows display.jsp
						response.sendRedirect("GetAllFeedback");
					} else {
						response.sendRedirect("Feedback_Insert.jsp?error=1");
					}
				}
		
		
			}
		


