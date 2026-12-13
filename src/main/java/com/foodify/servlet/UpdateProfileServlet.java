
package com.foodify.servlet;

import java.io.IOException;

import com.foodify.dao.UserDao;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/update-profile")
public class UpdateProfileServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private UserDao userDao;

	@Override
	public void init() {
		userDao = new UserDao();
	}

	@Override
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response)
					throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession(false);

		if (session == null || session.getAttribute("user") == null) {
			response.sendRedirect(
					request.getContextPath() + "/login.jsp");
			return;
		}

		User loggedInUser = (User) session.getAttribute("user");

		if (!"customer".equalsIgnoreCase(loggedInUser.getRole())) {
			response.sendError(HttpServletResponse.SC_FORBIDDEN,
					"Only customers can update this profile.");
			return;
		}

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");

		if (name == null || name.trim().isEmpty()
				|| email == null || email.trim().isEmpty()
				|| phone == null || phone.trim().isEmpty()) {

			response.sendRedirect(
					request.getContextPath() + "/profile?error=empty");
			return;
		}

		if (!email.trim().matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$")) {
			response.sendRedirect(
					request.getContextPath() + "/profile?error=email");
			return;
		}

		User updatedUser = new User();

		updatedUser.setUserId(loggedInUser.getUserId());
		updatedUser.setName(name.trim());
		updatedUser.setEmail(email.trim());
		updatedUser.setPhone(phone.trim());

		boolean updated = userDao.updateUserProfile(updatedUser);

		if (updated) {

			loggedInUser.setName(name.trim());
			loggedInUser.setEmail(email.trim());
			loggedInUser.setPhone(phone.trim());

			session.setAttribute("user", loggedInUser);

			response.sendRedirect(
					request.getContextPath() + "/profile?updated=true");

		} else {
			response.sendRedirect(
					request.getContextPath() + "/profile?error=failed");
		}
	}
}
