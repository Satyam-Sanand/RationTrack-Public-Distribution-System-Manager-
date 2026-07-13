package com.rationtrack.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * Singleton DB connection utility using JDBC. Configure DB credentials via
 * environment variables or update constants below.
 */
public class DBConnection {

	private static final String URL = System.getenv("DB_URL") != null ? System.getenv("DB_URL")
			: "jdbc:mysql://localhost:3306/rationtrack_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true";
	private static final String USER = System.getenv("DB_USER") != null ? System.getenv("DB_USER") : "root";
	private static final String PASSWORD = System.getenv("DB_PASS") != null ? System.getenv("DB_PASS") : "your_Password";

	static {
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
		} catch (ClassNotFoundException e) {
			throw new RuntimeException("MySQL JDBC Driver not found", e);
		}
	}

	/**
	 * Returns a new JDBC connection. Caller is responsible for closing it.
	 */
	public static Connection getConnection() throws SQLException {
		return DriverManager.getConnection(URL, USER, PASSWORD);
	}

	private DBConnection() {
	}
}
