package com.rationtrack.dao;

import com.rationtrack.util.DBConnection;
import org.mindrot.jbcrypt.BCrypt;

import java.sql.*;

public class AdminDAO {

	public int[] authenticate(String username, String plainPassword) throws SQLException {
		String sql = "SELECT id, password, role FROM admin_users WHERE username = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, username);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next()) {
					String hashed = rs.getString("password");
					if (BCrypt.checkpw(plainPassword, hashed)) {
						return new int[] { rs.getInt("id") };
					}
				}
			}
		}
		return null;
	}

	public String getFullName(int adminId) throws SQLException {
		String sql = "SELECT full_name FROM admin_users WHERE id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, adminId);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next())
					return rs.getString("full_name");
			}
		}
		return "Admin";
	}
}
