package com.Customer;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class CustomerDBUtil {

		
	    // Stores operation success flag
		private static boolean isSuccess;
		private static Connection con=null;
		private static Statement stmt=null;
		private static ResultSet rs=null;
		
		
		//login validate,customer login part
		public static List<Customer>loginValidate(String userName,String password){
			
			// Validates user credentials and returns matching customer details
			ArrayList<Customer> cus =new ArrayList<>();
			try {
				//DB CONNECTION CALL
				con=DBConnection.getConnection();
				
				// Create SQL statement
				stmt=con.createStatement();
				//SQL  QUERY
				String sql="select * from customer where userName='"+userName+"' and password='"+password+"'";
				rs=stmt.executeQuery(sql);
				
				// If match found, extract customer data
				if(rs.next()) {
					int id=rs.getInt(1);
					String name=rs.getString(2);
					String email=rs.getString(3);
					String phone=rs.getString(4);
					String userU=rs.getString(5);
					String passU=rs.getString(6);
					
					Customer c=new Customer(id,name,email,phone,userU,passU);
					cus.add(c);
				}
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			return cus;
			
		}
		
		//Insert Data Function ,Customer Register part
		public static boolean insertcustomer(String name,String email,String phone,String userName,String password){
			
			boolean isSuccess=false;
			
			//create the DB connection
			String url="jdbc:mysql://localhost:3306/online_customercare";
			String user="root";
			String pass="wasana123";
			
			try {
				//DB CONNECTION CALL
				Class.forName("com.mysql.jdbc.Driver");
				// Connect to DB
				Connection con=DriverManager.getConnection(url,user,pass);
				Statement stmt=con.createStatement();
				
				//SQL QUERY to insert new customer
				String sql= "insert into customer values(0,'"+name+"','"+email+"','"+phone+"','"+userName+"','"+password+"')";
				int rs=stmt.executeUpdate(sql);
				if(rs>0) {
					isSuccess=true; 
				}
				else {
					isSuccess=false;
				}
			}catch(Exception e) {
				e.printStackTrace();
			}
			return isSuccess;
			
		}
		
		//display customer details
		public static List<Customer>userProfile(String Id){
			
			int convertedID=Integer.parseInt(Id);
			ArrayList<Customer> cus=new ArrayList<>();
			try {
				
				//DB CONNECTION CALL
				con=DBConnection.getConnection();
				stmt=con.createStatement();
				//Query
				String sql="select * from customer where id= '"+convertedID+"' ";
				rs=stmt.executeQuery(sql);
				if(rs.next()) {
					int id=rs.getInt(1);
					String name=rs.getString(2);
					String email=rs.getString(3);
					String phone=rs.getString(4);
					String username=rs.getString(5);
					String password=rs.getString(6);
					
					Customer c=new Customer(id,name,email,phone,username,password);
					cus.add(c);
				}
				
				}catch(Exception e) {
					e.printStackTrace();
				}
				return cus;// Return list
				
			
		}

		// Customer profile update
		
		public static boolean updatecustomer(String id,String name,String email,String phone,String userName,String password) {
			
			try {
				//DB Connection
				con=DBConnection.getConnection();
				stmt=con.createStatement();
				
				//SQL
				String sql="update customer set name='"+name+"',email='"+email+"',phone='"+phone+"',username='"+userName+"',password='"+password+"'"+"  where id='"+id+"'";
				int rs=stmt.executeUpdate(sql);
				if(rs>0) {
					isSuccess=true;
					
				}else {
					isSuccess=false;
				}
				
			}catch(Exception e) {
				e.printStackTrace();
			}
			// Return operation status
			return isSuccess;
		} 
		
		//getCustomerDetails
		public static List<Customer>getCustomerDetails(String Id){
			
			int convertedID=Integer.parseInt(Id);
			
			ArrayList<Customer> cus=new ArrayList<>();
			try {
				
				//DB CONNECTION CALL
				con=DBConnection.getConnection();
				stmt=con.createStatement();
				//Query
				String sql="select * from customer where id= '"+convertedID+"' ";
				rs=stmt.executeQuery(sql);
				while(rs.next()) {
					int id=rs.getInt(1);
					String name=rs.getString(2);
					String email=rs.getString(3);
					String phone=rs.getString(4);
					String username=rs.getString(5);
					String password=rs.getString(6);
					
					Customer c=new Customer(id,name,email,phone,username,password);
					cus.add(c);
				}
				
				}catch(Exception e) {
					e.printStackTrace();
				}
				return cus;
		}
		
		//Customer details Delete
		public static boolean deletecustomer(String id) {
			int convID=Integer.parseInt(id);
			try {
				//DBConnection
				con=DBConnection.getConnection();
				stmt=con.createStatement();
				
				//SQL QUERY
				String sql="delete from customer where id='"+convID+"'";
				
				int rs=stmt.executeUpdate(sql);
				if(rs>0) {
					
					isSuccess=true;
				}else {
					
					isSuccess=false;
				}
				
			}catch(Exception e) {
				e.printStackTrace();
			}
			return isSuccess;
			
		}
		
		            
		
}
