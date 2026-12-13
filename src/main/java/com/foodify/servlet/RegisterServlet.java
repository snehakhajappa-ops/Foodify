
package com.foodify.servlet;

import java.io.IOException;
import java.nio.charset.StandardCharsets;

import com.foodify.dao.UserDao;
import com.foodify.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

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

		String name = request.getParameter("name");
		String email = request.getParameter("email");
		String phone = request.getParameter("phone");
		String password = request.getParameter("password");

		// Check empty fields
		if (name == null || email == null
				|| phone == null || password == null
				|| name.trim().isEmpty()
				|| email.trim().isEmpty()
				|| phone.trim().isEmpty()
				|| password.isEmpty()) {

			showError(request, response,
					"All fields are required.");
			return;
		}

		name = name.trim();
		email = email.trim();
		phone = phone.trim();

		// Validate name
		if (name.length() < 2 || name.length() > 100
				|| !name.matches("^[\\p{L}][\\p{L} .'-]*$")) {

			showError(request, response,
					"Please enter a valid name.");
			return;
		}

		// Validate email
		if (email.length() > 254
				|| !email.matches(
						"^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$")) {

			showError(request, response,
					"Please enter a valid email address.");
			return;
		}

		// Validate Indian mobile number
		if (!phone.matches("^[6-9][0-9]{9}$")) {

			showError(request, response,
					"Please enter a valid 10-digit Indian mobile number.");
			return;
		}

		// Validate password length and BCrypt byte limit
		if (password.length() < 8
				|| password.getBytes(StandardCharsets.UTF_8).length > 72) {

			showError(request, response,
					"Password must be at least 8 characters and within 72 UTF-8 bytes.");
			return;
		}

		// Validate password strength
		boolean hasUppercase = password.matches("(?s).* [A-Z].*".replace(" ", ""));
		boolean hasLowercase = password.matches("(?s).*[a-z].*");
		boolean hasDigit = password.matches("(?s).*[0-9].*");
		boolean hasSpecial = password.matches("(?s).*[^A-Za-z0-9].*");

		if (!hasUppercase || !hasLowercase
				|| !hasDigit || !hasSpecial) {

			showError(request, response,
					"Password must contain uppercase, lowercase, number and special character.");
			return;
		}

		// Create customer account
		User user = new User();

		user.setName(name);
		user.setEmail(email);
		user.setPhone(phone);
		user.setPassword(password);

		boolean registered = userDao.registerUser(user);

		if (registered) {

			response.sendRedirect(
					request.getContextPath() + "/login.jsp?registered=true");

		} else {

			showError(request, response,
					"Registration failed. This email may already be registered.");
		}
	}

	private void showError(HttpServletRequest request,
			HttpServletResponse response,
			String message) throws ServletException, IOException {

		request.setAttribute("errorMessage", message);

		request.getRequestDispatcher("/register.jsp")
		.forward(request, response);
	}
}
