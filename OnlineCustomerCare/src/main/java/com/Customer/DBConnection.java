package com.Customer;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

	private static String url="jdbc:mysql://localhost:3306/online_customercare";
	private static String user="root";
	private static String pass="wasana123";
	
	// Static variable to store a DB connection object
	private static Connection con;
	
	// Static method to get the database connection
	public static Connection getConnection() {
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con=DriverManager.getConnection(url,user,pass);
		}
		catch(Exception e) {
			System.out.println("Data base connection is not success!!!");
		}
		return con;
	}
}
