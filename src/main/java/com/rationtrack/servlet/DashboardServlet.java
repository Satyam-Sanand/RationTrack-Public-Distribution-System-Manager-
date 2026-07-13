package com.rationtrack.servlet;

import com.rationtrack.dao.*;
import com.rationtrack.model.Stock;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

	private final BeneficiaryDAO benDAO = new BeneficiaryDAO();
	private final StockDAO stockDAO = new StockDAO();
	private final DistributionDAO distDAO = new DistributionDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		if (!isLoggedIn(req)) {
			res.sendRedirect(req.getContextPath() + "/login");
			return;
		}

		try {
			String monthYear = LocalDate.now().toString().substring(0, 7); // YYYY-MM

			req.setAttribute("totalBeneficiaries", benDAO.getAllBeneficiaries().size());
			req.setAttribute("aplCount", benDAO.countByCategory("APL"));
			req.setAttribute("bplCount", benDAO.countByCategory("BPL"));
			req.setAttribute("aayCount", benDAO.countByCategory("AAY"));
			req.setAttribute("distThisMonth", distDAO.countThisMonth(monthYear));
			req.setAttribute("lowStockItems", stockDAO.getLowStockItems());
			req.setAttribute("stocks", stockDAO.getAllStocks());
			req.setAttribute("monthlySummary", distDAO.getMonthlySummary(monthYear));
			req.setAttribute("currentMonth", monthYear);

		} catch (Exception e) {
			req.setAttribute("error", "Error loading dashboard: " + e.getMessage());
		}

		req.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(req, res);
	}

	private boolean isLoggedIn(HttpServletRequest req) {
		HttpSession s = req.getSession(false);
		return s != null && s.getAttribute("adminId") != null;
	}
}
