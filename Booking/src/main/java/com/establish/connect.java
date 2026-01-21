package com.establish;

import java.sql.Connection;
import java.sql.DriverManager;

public class connect {
	public static Connection getConnection() {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/stbs","root","tiger");
			System.out.println("connection established");
			return con;
		}catch(Exception e) {
			e.printStackTrace();
		}
		return null;
	}


}
