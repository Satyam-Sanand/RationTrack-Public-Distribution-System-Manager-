package com.rationtrack.dao;

import com.rationtrack.model.Stock;
import com.rationtrack.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StockDAO {

	// ---- GET ALL STOCKS ----
	public List<Stock> getAllStocks() throws SQLException {
		List<Stock> list = new ArrayList<>();
		String sql = "SELECT * FROM stock_inventory ORDER BY commodity_name";
		try (Connection con = DBConnection.getConnection();
				Statement st = con.createStatement();
				ResultSet rs = st.executeQuery(sql)) {
			while (rs.next())
				list.add(mapRow(rs));
		}
		return list;
	}

	// ---- GET STOCK BY ID ----
	public Stock getStockById(int id) throws SQLException {
		String sql = "SELECT * FROM stock_inventory WHERE id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setInt(1, id);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next())
					return mapRow(rs);
			}
		}
		return null;
	}

	// ---- ADD STOCK (inward) ----
	public boolean addStock(int commodityId, double qty, int adminId, String remarks) throws SQLException {
		Connection con = null;
		try {
			con = DBConnection.getConnection();
			con.setAutoCommit(false);

			// Update inventory
			String updateSql = "UPDATE stock_inventory SET quantity_kg = quantity_kg + ? WHERE id = ?";
			try (PreparedStatement ps = con.prepareStatement(updateSql)) {
				ps.setDouble(1, qty);
				ps.setInt(2, commodityId);
				ps.executeUpdate();
			}

			// Log transaction
			String logSql = "INSERT INTO stock_transactions (commodity_id, txn_type, quantity, remarks, admin_id) VALUES (?,?,?,?,?)";
			try (PreparedStatement ps = con.prepareStatement(logSql)) {
				ps.setInt(1, commodityId);
				ps.setString(2, "INWARD");
				ps.setDouble(3, qty);
				ps.setString(4, remarks);
				ps.setInt(5, adminId);
				ps.executeUpdate();
			}

			con.commit();
			return true;
		} catch (SQLException e) {
			if (con != null)
				con.rollback();
			throw e;
		} finally {
			if (con != null) {
				con.setAutoCommit(true);
				con.close();
			}
		}
	}

	// ---- DEDUCT STOCK (outward) ----
	public boolean deductStock(int commodityId, double qty, int adminId, String remarks) throws SQLException {
		Connection con = null;
		try {
			con = DBConnection.getConnection();
			con.setAutoCommit(false);

			// Check current quantity
			Stock s = getStockById(commodityId);
			if (s == null || s.getQuantityKg() < qty) {
				con.rollback();
				return false;
			}

			String updateSql = "UPDATE stock_inventory SET quantity_kg = quantity_kg - ? WHERE id = ?";
			try (PreparedStatement ps = con.prepareStatement(updateSql)) {
				ps.setDouble(1, qty);
				ps.setInt(2, commodityId);
				ps.executeUpdate();
			}

			String logSql = "INSERT INTO stock_transactions (commodity_id, txn_type, quantity, remarks, admin_id) VALUES (?,?,?,?,?)";
			try (PreparedStatement ps = con.prepareStatement(logSql)) {
				ps.setInt(1, commodityId);
				ps.setString(2, "OUTWARD");
				ps.setDouble(3, qty);
				ps.setString(4, remarks);
				ps.setInt(5, adminId);
				ps.executeUpdate();
			}

			con.commit();
			return true;
		} catch (SQLException e) {
			if (con != null)
				con.rollback();
			throw e;
		} finally {
			if (con != null) {
				con.setAutoCommit(true);
				con.close();
			}
		}
	}

	// ---- ADD NEW COMMODITY ----
	public boolean addCommodity(Stock s) throws SQLException {
		String sql = "INSERT INTO stock_inventory (commodity_name, unit, quantity_kg, threshold_kg) VALUES (?,?,?,?)";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, s.getCommodityName());
			ps.setString(2, s.getUnit());
			ps.setDouble(3, s.getQuantityKg());
			ps.setDouble(4, s.getThresholdKg());
			return ps.executeUpdate() > 0;
		}
	}

	// ---- GET LOW STOCK ALERTS ----
	public List<Stock> getLowStockItems() throws SQLException {
		List<Stock> list = new ArrayList<>();
		String sql = "SELECT * FROM stock_inventory WHERE quantity_kg <= threshold_kg";
		try (Connection con = DBConnection.getConnection();
				Statement st = con.createStatement();
				ResultSet rs = st.executeQuery(sql)) {
			while (rs.next())
				list.add(mapRow(rs));
		}
		return list;
	}

	// ---- GET ENTITLEMENT FOR CATEGORY + COMMODITY ----
	public double getEntitlement(String category, int commodityId) throws SQLException {
		String sql = "SELECT qty_per_member FROM entitlement_rules WHERE category = ? AND commodity_id = ?";
		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, category);
			ps.setInt(2, commodityId);
			try (ResultSet rs = ps.executeQuery()) {
				if (rs.next())
					return rs.getDouble(1);
			}
		}
		return 0;
	}

	private Stock mapRow(ResultSet rs) throws SQLException {
		Stock s = new Stock();
		s.setId(rs.getInt("id"));
		s.setCommodityName(rs.getString("commodity_name"));
		s.setUnit(rs.getString("unit"));
		s.setQuantityKg(rs.getDouble("quantity_kg"));
		s.setThresholdKg(rs.getDouble("threshold_kg"));
		s.setLastUpdated(rs.getTimestamp("last_updated"));
		return s;
	}
}
