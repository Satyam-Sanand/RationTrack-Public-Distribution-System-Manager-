package com.rationtrack.servlet;

import com.rationtrack.dao.BeneficiaryDAO;
import com.rationtrack.model.Beneficiary;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/beneficiaries")
public class BeneficiaryServlet extends HttpServlet {

	private final BeneficiaryDAO dao = new BeneficiaryDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		if (!isLoggedIn(req)) {
			res.sendRedirect(req.getContextPath() + "/login");
			return;
		}

		String action = req.getParameter("action");
		if (action == null)
			action = "list";

		try {
			switch (action) {
			case "add":
				req.getRequestDispatcher("/WEB-INF/views/beneficiary_form.jsp").forward(req, res);
				break;
			case "edit":
				int id = Integer.parseInt(req.getParameter("id"));
				req.setAttribute("beneficiary", dao.getBeneficiaryById(id));
				req.getRequestDispatcher("/WEB-INF/views/beneficiary_form.jsp").forward(req, res);
				break;
			case "deactivate":
				int did = Integer.parseInt(req.getParameter("id"));
				dao.deactivateBeneficiary(did);
				res.sendRedirect(req.getContextPath() + "/beneficiaries?success=Beneficiary+deactivated");
				break;
			case "search":
				String kw = req.getParameter("q");
				req.setAttribute("beneficiaries", dao.searchBeneficiaries(kw));
				req.setAttribute("searchQuery", kw);
				req.getRequestDispatcher("/WEB-INF/views/beneficiaries.jsp").forward(req, res);
				break;
			default:
				req.setAttribute("beneficiaries", dao.getAllBeneficiaries());
				req.setAttribute("success", req.getParameter("success"));
				req.getRequestDispatcher("/WEB-INF/views/beneficiaries.jsp").forward(req, res);
			}
		} catch (Exception e) {
			req.setAttribute("error", e.getMessage());
			req.getRequestDispatcher("/WEB-INF/views/beneficiaries.jsp").forward(req, res);
		}
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {

		if (!isLoggedIn(req)) {
			res.sendRedirect(req.getContextPath() + "/login");
			return;
		}

		String action = req.getParameter("action");
		try {
			if ("add".equals(action)) {
				Beneficiary b = extractFromRequest(req);
				dao.addBeneficiary(b);
				res.sendRedirect(req.getContextPath() + "/beneficiaries?success=Beneficiary+registered+successfully");
			} else if ("edit".equals(action)) {
				Beneficiary b = extractFromRequest(req);
				b.setId(Integer.parseInt(req.getParameter("id")));
				b.setActive(req.getParameter("is_active") != null);
				dao.updateBeneficiary(b);
				res.sendRedirect(req.getContextPath() + "/beneficiaries?success=Beneficiary+updated+successfully");
			}
		} catch (Exception e) {
			req.setAttribute("error", "Error: " + e.getMessage());
			req.getRequestDispatcher("/WEB-INF/views/beneficiary_form.jsp").forward(req, res);
		}
	}

	private Beneficiary extractFromRequest(HttpServletRequest req) {
		Beneficiary b = new Beneficiary();
		b.setRationCardNo(req.getParameter("ration_card_no").trim());
		b.setHeadName(req.getParameter("head_name").trim());
		b.setAddress(req.getParameter("address").trim());
		b.setWardNo(req.getParameter("ward_no"));
		b.setCategory(req.getParameter("category"));
		b.setFamilyMembers(Integer.parseInt(req.getParameter("family_members")));
		b.setMobile(req.getParameter("mobile"));
		b.setAadharNo(req.getParameter("aadhar_no"));
		return b;
	}

	private boolean isLoggedIn(HttpServletRequest req) {
		HttpSession s = req.getSession(false);
		return s != null && s.getAttribute("adminId") != null;
	}
}
