package com.rationtrack.servlet;

import com.rationtrack.dao.*;
import com.rationtrack.model.DistributionRecord;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/distribution")
public class DistributionServlet extends HttpServlet {

	private final DistributionDAO distDAO = new DistributionDAO();
	private final BeneficiaryDAO benDAO = new BeneficiaryDAO();
	private final StockDAO stockDAO = new StockDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		if (!isLoggedIn(req)) {
			res.sendRedirect(req.getContextPath() + "/login");
			return;
		}

		String action = req.getParameter("action");
		if (action == null)
			action = "list";

		String monthYear = req.getParameter("month");
		if (monthYear == null || monthYear.isEmpty()) {
			monthYear = LocalDate.now().toString().substring(0, 7);
		}

		try {
			switch (action) {
			case "new":
				req.setAttribute("beneficiaries", benDAO.getActiveBeneficiaries());
				req.setAttribute("stocks", stockDAO.getAllStocks());
				req.setAttribute("currentMonth", monthYear);
				req.getRequestDispatcher("/WEB-INF/views/distribution_form.jsp").forward(req, res);
				break;
			case "pending":
				req.setAttribute("records", distDAO.getPendingRecords(monthYear));
				req.setAttribute("currentMonth", monthYear);
				req.setAttribute("view", "pending");
				req.getRequestDispatcher("/WEB-INF/views/distribution.jsp").forward(req, res);
				break;
			case "collect":
				int id = Integer.parseInt(req.getParameter("id"));
				distDAO.markCollected(id);
				res.sendRedirect(req.getContextPath() + "/distribution?success=Marked+as+collected&month=" + monthYear);
				break;
			default:
				req.setAttribute("records", distDAO.getAllRecords(monthYear));
				req.setAttribute("currentMonth", monthYear);
				req.setAttribute("success", req.getParameter("success"));
				req.getRequestDispatcher("/WEB-INF/views/distribution.jsp").forward(req, res);
			}
		} catch (Exception e) {
			req.setAttribute("error", e.getMessage());
			req.getRequestDispatcher("/WEB-INF/views/distribution.jsp").forward(req, res);
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		if (!isLoggedIn(req)) {
			res.sendRedirect(req.getContextPath() + "/login");
			return;
		}

		int adminId = (int) req.getSession().getAttribute("adminId");
		int benId = Integer.parseInt(req.getParameter("beneficiary_id"));
		int commodityId = Integer.parseInt(req.getParameter("commodity_id"));
		String monthYear = req.getParameter("month_year");

		try {
			// Check duplicate
			if (distDAO.alreadyDistributed(benId, commodityId, monthYear)) {
				req.setAttribute("error", "This beneficiary has already received this commodity for " + monthYear);
				req.setAttribute("beneficiaries", benDAO.getActiveBeneficiaries());
				req.setAttribute("stocks", stockDAO.getAllStocks());
				req.setAttribute("currentMonth", monthYear);
				req.getRequestDispatcher("/WEB-INF/views/distribution_form.jsp").forward(req, res);
				return;
			}

			double qty = Double.parseDouble(req.getParameter("quantity_given"));

			// Deduct from stock
			boolean stockOk = stockDAO.deductStock(commodityId, qty, adminId, "Monthly distribution");
			if (!stockOk) {
				req.setAttribute("error", "Insufficient stock to complete this distribution.");
				req.setAttribute("beneficiaries", benDAO.getActiveBeneficiaries());
				req.setAttribute("stocks", stockDAO.getAllStocks());
				req.setAttribute("currentMonth", monthYear);
				req.getRequestDispatcher("/WEB-INF/views/distribution_form.jsp").forward(req, res);
				return;
			}

			DistributionRecord dr = new DistributionRecord();
			dr.setBeneficiaryId(benId);
			dr.setCommodityId(commodityId);
			dr.setMonthYear(monthYear);
			dr.setQuantityGiven(qty);
			dr.setRemarks(req.getParameter("remarks"));

			distDAO.createDistribution(dr, adminId);
			res.sendRedirect(req.getContextPath() + "/distribution?success=Distribution+recorded+successfully&month="
					+ monthYear);

		} catch (Exception e) {
			req.setAttribute("error", "Error: " + e.getMessage());
			req.getRequestDispatcher("/WEB-INF/views/distribution_form.jsp").forward(req, res);
		}
	}

	private boolean isLoggedIn(HttpServletRequest req) {
		HttpSession s = req.getSession(false);
		return s != null && s.getAttribute("adminId") != null;
	}
}
