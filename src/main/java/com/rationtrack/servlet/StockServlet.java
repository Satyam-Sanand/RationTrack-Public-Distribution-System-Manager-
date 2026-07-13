package com.rationtrack.servlet;

import com.rationtrack.dao.StockDAO;
import com.rationtrack.model.Stock;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/stock")
public class StockServlet extends HttpServlet {

	private final StockDAO dao = new StockDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		if (!isLoggedIn(req)) {
			res.sendRedirect(req.getContextPath() + "/login");
			return;
		}

		try {
			req.setAttribute("stocks", dao.getAllStocks());
			req.setAttribute("lowStocks", dao.getLowStockItems());
			req.setAttribute("success", req.getParameter("success"));
			req.setAttribute("error", req.getParameter("error"));
		} catch (Exception e) {
			req.setAttribute("error", e.getMessage());
		}
		req.getRequestDispatcher("/WEB-INF/views/stock.jsp").forward(req, res);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		if (!isLoggedIn(req)) {
			res.sendRedirect(req.getContextPath() + "/login");
			return;
		}

		String action = req.getParameter("action");
		int adminId = (int) req.getSession().getAttribute("adminId");

		try {
			switch (action) {
			case "inward": {
				int commodityId = Integer.parseInt(req.getParameter("commodity_id"));
				double qty = Double.parseDouble(req.getParameter("quantity"));
				String remarks = req.getParameter("remarks");
				dao.addStock(commodityId, qty, adminId, remarks);
				res.sendRedirect(req.getContextPath() + "/stock?success=Stock+added+successfully");
				break;
			}
			case "outward": {
				int commodityId = Integer.parseInt(req.getParameter("commodity_id"));
				double qty = Double.parseDouble(req.getParameter("quantity"));
				String remarks = req.getParameter("remarks");
				boolean ok = dao.deductStock(commodityId, qty, adminId, remarks);
				if (ok) {
					res.sendRedirect(req.getContextPath() + "/stock?success=Stock+deducted+successfully");
				} else {
					res.sendRedirect(req.getContextPath() + "/stock?error=Insufficient+stock+available");
				}
				break;
			}
			case "add_commodity": {
				Stock s = new Stock(req.getParameter("commodity_name"), req.getParameter("unit"),
						Double.parseDouble(req.getParameter("quantity_kg")),
						Double.parseDouble(req.getParameter("threshold_kg")));
				dao.addCommodity(s);
				res.sendRedirect(req.getContextPath() + "/stock?success=Commodity+added+successfully");
				break;
			}
			default:
				res.sendRedirect(req.getContextPath() + "/stock");
			}
		} catch (Exception e) {
			res.sendRedirect(req.getContextPath() + "/stock?error=" + e.getMessage());
		}
	}

	private boolean isLoggedIn(HttpServletRequest req) {
		HttpSession s = req.getSession(false);
		return s != null && s.getAttribute("adminId") != null;
	}
}
