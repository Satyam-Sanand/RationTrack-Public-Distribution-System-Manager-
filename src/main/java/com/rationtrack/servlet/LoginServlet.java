package com.rationtrack.servlet;

import com.rationtrack.dao.AdminDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

	private final AdminDAO adminDAO = new AdminDAO();

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		HttpSession session = req.getSession(false);
		if (session != null && session.getAttribute("adminId") != null) {
			res.sendRedirect(req.getContextPath() + "/dashboard");
			return;
		}
		req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
	}

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
		String username = req.getParameter("username");
		String password = req.getParameter("password");

		try {
			int[] result = adminDAO.authenticate(username, password);
			if (result != null) {
				HttpSession session = req.getSession(true);
				session.setAttribute("adminId", result[0]);
				session.setAttribute("adminName", adminDAO.getFullName(result[0]));
				session.setMaxInactiveInterval(30 * 60); // 30 min
				res.sendRedirect(req.getContextPath() + "/dashboard");
			} else {
				req.setAttribute("error", "Invalid username or password.");
				req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
			}
		} catch (Exception e) {
			req.setAttribute("error", "Database error: " + e.getMessage());
			req.getRequestDispatcher("/WEB-INF/views/login.jsp").forward(req, res);
		}
	}
}
