package com.rationtrack.dao;

import com.rationtrack.model.DistributionRecord;
import com.rationtrack.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DistributionDAO {

	// ---- CREATE DISTRIBUTION RECORD ----
	public boolean createDistribution(DistributionRecord dr, int adminId) throws SQLException {
		String sql = "INSERT INTO distribution_records (beneficiary_id, commodity_id, month_year, quantity_given, admin_id, remarks) VALUES (?,?,?,?,?,?)";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, dr.getBeneficiaryId());
			ps.setInt(2, dr.getCommodityId());
			ps.setString(3, dr.getMonthYear());
			ps.setDouble(4, dr.getQuantityGiven());
			ps.setInt(5, adminId);
			ps.setString(6, dr.getRemarks());
			return ps.executeUpdate() > 0;
		}
	}

	// ---- GET ALL RECORDS (with join) ----
	public List<DistributionRecord> getAllRecords(String monthYear) throws SQLException {
		List<DistributionRecord> list = new ArrayList<>();
		String sql = "SELECT dr.*, b.head_name, b.ration_card_no, b.category, s.commodity_name "
				+ "FROM distribution_records dr " + "JOIN beneficiaries b ON dr.beneficiary_id = b.id "
				+ "JOIN stock_inventory s ON dr.commodity_id = s.id "
				+ (monthYear != null ? "WHERE dr.month_year = ? " : "") + "ORDER BY dr.distribution_date DESC";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			if (monthYear != null)
				ps.setString(1, monthYear);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next())
					list.add(mapRow(rs));
			}
		}
		return list;
	}

	// ---- GET PENDING (not collected) ----
	public List<DistributionRecord> getPendingRecords(String monthYear) throws SQLException {
		List<DistributionRecord> list = new ArrayList<>();
		String sql = "SELECT dr.*, b.head_name, b.ration_card_no, b.category, s.commodity_name "
				+ "FROM distribution_records dr " + "JOIN beneficiaries b ON dr.beneficiary_id = b.id "
				+ "JOIN stock_inventory s ON dr.commodity_id = s.id " + "WHERE dr.collected = FALSE "
				+ (monthYear != null ? "AND dr.month_year = ? " : "") + "ORDER BY b.head_name";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			if (monthYear != null)
				ps.setString(1, monthYear);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next())
					list.add(mapRow(rs));
			}
		}
		return list;
	}

	// ---- MARK AS COLLECTED ----
	public boolean markCollected(int recordId) throws SQLException {
		String sql = "UPDATE distribution_records SET collected = TRUE, collected_on = NOW() WHERE id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, recordId);
			return ps.executeUpdate() > 0;
		}
	}

	// ---- CHECK IF ALREADY DISTRIBUTED ----
	public boolean alreadyDistributed(int beneficiaryId, int commodityId, String monthYear) throws SQLException {
		String sql = "SELECT COUNT(*) FROM distribution_records WHERE beneficiary_id=? AND commodity_id=? AND month_year=?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, beneficiaryId);
			ps.setInt(2, commodityId);
			ps.setString(3, monthYear);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next())
					return rs.getInt(1) > 0;
			}
		}
		return false;
	}

	// ---- SUMMARY: total distributed per commodity this month ----
	public List<Object[]> getMonthlySummary(String monthYear) throws SQLException {
		List<Object[]> list = new ArrayList<>();
		String sql = "SELECT s.commodity_name, SUM(dr.quantity_given) as total, COUNT(dr.id) as beneficiary_count "
				+ "FROM distribution_records dr " + "JOIN stock_inventory s ON dr.commodity_id = s.id "
				+ "WHERE dr.month_year = ? " + "GROUP BY s.commodity_name";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, monthYear);
			try (ResultSet rs = ps.executeQuery()) {
				while (rs.next()) {
					list.add(new Object[] { rs.getString("commodity_name"), rs.getDouble("total"),
							rs.getInt("beneficiary_count") });
				}
			}
		}
		return list;
	}

	// ---- COUNT DISTRIBUTIONS THIS MONTH ----
	public int countThisMonth(String monthYear) throws SQLException {
		String sql = "SELECT COUNT(*) FROM distribution_records WHERE month_year = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, monthYear);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next())
					return rs.getInt(1);
			}
		}
		return 0;
	}

	private DistributionRecord mapRow(ResultSet rs) throws SQLException {
		DistributionRecord dr = new DistributionRecord();
		dr.setId(rs.getInt("id"));
		dr.setBeneficiaryId(rs.getInt("beneficiary_id"));
		dr.setBeneficiaryName(rs.getString("head_name"));
		dr.setRationCardNo(rs.getString("ration_card_no"));
		dr.setCategory(rs.getString("category"));
		dr.setCommodityId(rs.getInt("commodity_id"));
		dr.setCommodityName(rs.getString("commodity_name"));
		dr.setMonthYear(rs.getString("month_year"));
		dr.setQuantityGiven(rs.getDouble("quantity_given"));
		dr.setCollected(rs.getBoolean("collected"));
		dr.setCollectedOn(rs.getTimestamp("collected_on"));
		dr.setDistributionDate(rs.getTimestamp("distribution_date"));
		dr.setRemarks(rs.getString("remarks"));
		return dr;
	}
}
