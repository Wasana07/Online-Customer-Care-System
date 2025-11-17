package Hotel;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
public class FeedbackController {

	//Connect DB
		private static boolean isSuccess;
		private static Connection con =null;  
		private static Statement stmt=null;
		private static ResultSet rs=null;
		
		//Insert Data Function
		public static boolean insertdata(String name , String email , String description) {
			boolean isSuccess =false;
			try {
				//DB CONNECTION CALL
				con =DBConnection.getConnection();
				stmt=con.createStatement();
				
				//SQL QUERY
				String sql ="insert into feedback values(0,'"+name+"' , '"+email+"' , '"+description+"' ) ";
				int rs = stmt.executeUpdate(sql);
				if(rs>0) {
					isSuccess =true;
				}
				else {
					isSuccess=false;
				}   
				
			}catch(Exception e) {
				e.printStackTrace();
			}
			return isSuccess;
		}
		//GetById
	   public static List <FeedbackModel> getById(String Id){
		   
		   int convertedID =Integer.parseInt(Id);
		   
		   ArrayList <FeedbackModel> feedback =new ArrayList<>();
		   
		   try {
			   //DB Connection
			   con =DBConnection.getConnection();
				stmt=con.createStatement();
				
				//Query
				String sql ="select * from feedback where id '"+convertedID+"' " ;
				
				rs= stmt.executeQuery(sql);
				
				while(rs.next()) {
					int id =rs.getInt(1);
					String name =rs.getString(2);
					String email =rs.getString(3);
					String description =rs.getString(4);
					
					FeedbackModel fb = new FeedbackModel(id,name,email,description);
					feedback.add(fb);	
				 }
				}
		    catch(Exception e) {
			   e.printStackTrace();
		      }
		   return feedback;
	  }
	   //GetAll Data
	   public static List<FeedbackModel> getAllFeedback (){
		   ArrayList <FeedbackModel> feedbacks =new ArrayList<>();
		   
		   try {
			   //DB Connection
			   con =DBConnection.getConnection();
				stmt=con.createStatement();
				
				//Query
				String sql ="select *from feedback";
				
				rs= stmt.executeQuery(sql);
				
				while(rs.next()) {
					int id =rs.getInt(1);
					String name =rs.getString(2);
					String email =rs.getString(3);
					String description =rs.getString(4);
					
					FeedbackModel fb = new FeedbackModel(id,name,email,description);
					feedbacks.add(fb);	
				 }
				}
		    catch(Exception e) {
			   e.printStackTrace();
		      }
		   return feedbacks;
	   }
		//Update Data
	   public static boolean updatedata(String id,String name, String email,String description) {
	     try {
	    	//DB Connection
			   con =DBConnection.getConnection();
				stmt=con.createStatement();
				
				//SQL Query
				String sql ="update feedback set name='"+name+"',email='"+email+"' , description='"+description+"' where id='"+id+ "' "; 
				 
				
				int rs=stmt.executeUpdate(sql);
				if(rs>0) {
					isSuccess =true;
				}
				else {
					isSuccess=false;
				}   
	     }
	     catch(Exception e) {
	    	 e.printStackTrace();
	     }
	     return isSuccess;
	   }
	   //Delete Data
	   public static boolean deletedata(String id) {
		   int convID =Integer.parseInt(id);
		   try {
			   //DB Connection
			   con =DBConnection.getConnection();
			   stmt=con.createStatement();
			   String sql ="delete from feedback where id='"+convID+"' ";
			   
			   int rs=stmt.executeUpdate(sql);
				if(rs>0) {
					isSuccess =true;
				}
				else {
					isSuccess=false;
				}   
		   }
		   catch(Exception e) {
			   e.printStackTrace();
		   }
		   return isSuccess;
	   }
}
