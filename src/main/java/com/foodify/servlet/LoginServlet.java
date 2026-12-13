
package com.foodify.servlet;

import java.io.IOException;

import com.foodify.dao.UserDao;
import com.foodify.model.User;
import com.foodify.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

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

		String email = request.getParameter("email");
		String password = request.getParameter("password");

		if (email == null || password == null
				|| email.trim().isEmpty() || password.isEmpty()) {

			showError(request, response,
					"Please enter your email and password.");
			return;
		}

		email = email.trim();

		if (email.length() > 254 || password.length() > 72
				|| !email.matches("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {

			showError(request, response,
					"Please enter valid login details.");
			return;
		}

		User user = userDao.getUserByEmail(email);

		if (user != null && user.getPassword() != null
				&& PasswordUtil.checkPassword(password, user.getPassword())) {

			// Prevent session fixation
			HttpSession session = request.getSession();
			request.changeSessionId();

			session.setAttribute("user", user);

			if ("admin".equalsIgnoreCase(user.getRole())) {
				response.sendRedirect(request.getContextPath() + "/admin");
			} else {
				response.sendRedirect(request.getContextPath() + "/restaurants");
			}

		} else {

			showError(request, response,
					"Invalid email or password.");
		}
	}

	private void showError(HttpServletRequest request,
			HttpServletResponse response,
			String message) throws ServletException, IOException {

		request.setAttribute("errorMessage", message);

		request.getRequestDispatcher("/login.jsp")
		.forward(request, response);
	}
}
