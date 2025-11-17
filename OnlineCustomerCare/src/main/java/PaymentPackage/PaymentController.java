package PaymentPackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;



public class PaymentController {
	
	//Connect DB
		private static boolean isSuccess;
		private static Connection con =null;
		private static Statement stmt=null;
		private static ResultSet rs=null;
		
		//Insert Data Function
		public static boolean insertdata( String name, String email, String phoneNumber, String paymentAmount) {
			boolean isSuccess =false;
			
			try {
				//DB CONNECTION CALL
				con =DBConnection.getConnection();
				stmt=con.createStatement();
				
				//SQL QUERY
				String sql ="insert into payment values(0,'"+name+"' , '"+email+"' , '"+phoneNumber+"' , '"+paymentAmount+"') ";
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
		   public static List <PaymentModel> getById(String Id){
			   
			   int convertedID =Integer.parseInt(Id);
			   
			   ArrayList <PaymentModel> payment =new ArrayList<>();
			   
			   try {
				   //DB Connection
				   con =DBConnection.getConnection();
					stmt=con.createStatement();
					
					//Query
					String sql ="select * from payment where id '"+convertedID+"' " ;
					
					rs= stmt.executeQuery(sql);
					
					while(rs.next()) {
						int id =rs.getInt(1);
						String name =rs.getString(2);
						String email =rs.getString(3);
						String phoneNumber =rs.getString(4);
						String paymentAmount =rs.getString(5);
						
						PaymentModel pb = new PaymentModel(id,name,email,phoneNumber,paymentAmount);
						payment.add(pb);	
					 }
					}
			    catch(Exception e) {
				   e.printStackTrace();
			      }
			   return payment;
		  }
		   
		 //GetAll Data
		   public static List <PaymentModel> getAllPayment (){
			   ArrayList <PaymentModel> payments =new ArrayList<>();
			   
			   try {
				   //DB Connection
				   con =DBConnection.getConnection();
					stmt=con.createStatement();
					
					//Query
					String sql ="select *from payment";
					
					rs= stmt.executeQuery(sql);
					
					while(rs.next()) {
						int id =rs.getInt(1);
						String name =rs.getString(2);
						String email =rs.getString(3);
						String phoneNumber =rs.getString(4);
						String paymentAmount =rs.getString(5);
						
						PaymentModel pb = new PaymentModel(id,name,email,phoneNumber,paymentAmount);
						payments.add(pb);	
					 }
					}
			    catch(Exception e) {
				   e.printStackTrace();
			      }
			   return payments;
		   }
		 //Update Data
		   public static boolean updatedata(String id,String name, String email,String phoneNumber,String paymentAmount) {
		     try {
		    	//DB Connection
				   con =DBConnection.getConnection();
					stmt=con.createStatement();
					
					//SQL Query
					String sql ="update payment set name='"+name+"',email='"+email+"' , phoneNumber='"+phoneNumber+"' ,paymentAmount='"+paymentAmount+"' where id='"+id+ "' "; 
					 
					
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
				   String sql ="delete from payment where id='"+convID+"' ";
				   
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
