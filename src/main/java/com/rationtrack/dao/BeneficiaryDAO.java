package com.rationtrack.dao;

import com.rationtrack.model.Beneficiary;
import com.rationtrack.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BeneficiaryDAO {

	// ---- INSERT ----
	public boolean addBeneficiary(Beneficiary b) throws SQLException {
		String sql = "INSERT INTO beneficiaries (ration_card_no, head_name, address, ward_no, category, family_members, mobile, aadhar_no) VALUES (?,?,?,?,?,?,?,?)";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, b.getRationCardNo());
			ps.setString(2, b.getHeadName());
			ps.setString(3, b.getAddress());
			ps.setString(4, b.getWardNo());
			ps.setString(5, b.getCategory());
			ps.setInt(6, b.getFamilyMembers());
			ps.setString(7, b.getMobile());
			ps.setString(8, b.getAadharNo());
			return ps.executeUpdate() > 0;
		}
	}

	// ---- SELECT ALL ----
	public List<Beneficiary> getAllBeneficiaries() throws SQLException {
		List<Beneficiary> list = new ArrayList<>();
		String sql = "SELECT * FROM beneficiaries ORDER BY registered_on DESC";
		try (Connection con = DBConnection.getConnection();
				Statement st = con.createStatement();
				ResultSet rs = st.executeQuery(sql)) {
			while (rs.next())
				list.add(mapRow(rs));
		}
		return list;
	}

	// ---- SELECT ACTIVE ONLY ----
	public List<Beneficiary> getActiveBeneficiaries() throws SQLException {
		List<Beneficiary> list = new ArrayList<>();
		String sql = "SELECT * FROM beneficiaries WHERE is_active = TRUE ORDER BY head_name";
		try (Connection con = DBConnection.getConnection();
				Statement st = con.createStatement();
				ResultSet rs = st.executeQuery(sql)) {
			while (rs.next())
				list.add(mapRow(rs));
		}
		return list;
	}

	// ---- SELECT BY ID ----
	public Beneficiary getBeneficiaryById(int id) throws SQLException {
		String sql = "SELECT * FROM beneficiaries WHERE id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next())
					return mapRow(rs);
			}
		}
		return null;
	}

	// ---- SEARCH ----
	public List<Beneficiary> searchBeneficiaries(String keyword) throws SQLException {
		List<Beneficiary> list = new ArrayList<>();
		String sql = "SELECT * FROM beneficiaries WHERE ration_card_no LIKE ? OR head_name LIKE ? OR mobile LIKE ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			String kw = "%" + keyword + "%";
			ps.setString(1, kw);
			ps.setString(2, kw);
			ps.setString(3, kw);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next())
					list.add(mapRow(rs));
			}
		}
		return list;
	}

	// ---- UPDATE ----
	public boolean updateBeneficiary(Beneficiary b) throws SQLException {
		String sql = "UPDATE beneficiaries SET head_name=?, address=?, ward_no=?, category=?, family_members=?, mobile=?, aadhar_no=?, is_active=? WHERE id=?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, b.getHeadName());
			ps.setString(2, b.getAddress());
			ps.setString(3, b.getWardNo());
			ps.setString(4, b.getCategory());
			ps.setInt(5, b.getFamilyMembers());
			ps.setString(6, b.getMobile());
			ps.setString(7, b.getAadharNo());
			ps.setBoolean(8, b.isActive());
			ps.setInt(9, b.getId());
			return ps.executeUpdate() > 0;
		}
	}

	// ---- DEACTIVATE (soft delete) ----
	public boolean deactivateBeneficiary(int id) throws SQLException {
		String sql = "UPDATE beneficiaries SET is_active = FALSE WHERE id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, id);
			return ps.executeUpdate() > 0;
		}
	}

	// ---- COUNT BY CATEGORY ----
	public int countByCategory(String category) throws SQLException {
		String sql = "SELECT COUNT(*) FROM beneficiaries WHERE category = ? AND is_active = TRUE";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, category);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next())
					return rs.getInt(1);
			}
		}
		return 0;
	}

	// ---- MAP ROW ----
	private Beneficiary mapRow(ResultSet rs) throws SQLException {
		Beneficiary b = new Beneficiary();
		b.setId(rs.getInt("id"));
		b.setRationCardNo(rs.getString("ration_card_no"));
		b.setHeadName(rs.getString("head_name"));
		b.setAddress(rs.getString("address"));
		b.setWardNo(rs.getString("ward_no"));
		b.setCategory(rs.getString("category"));
		b.setFamilyMembers(rs.getInt("family_members"));
		b.setMobile(rs.getString("mobile"));
		b.setAadharNo(rs.getString("aadhar_no"));
		b.setActive(rs.getBoolean("is_active"));
		b.setRegisteredOn(rs.getTimestamp("registered_on"));
		return b;
	}
}
