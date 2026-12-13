
package com.foodify.filter;

import java.io.IOException;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebFilter(urlPatterns = {
		"/profile",
		"/update-profile",
		"/cart",
		"/checkout",
		"/my-orders",
		"/cancel-order",
		"/order-details",
		"/my-favorites",
		"/favorite",
		"/submit-review",
		"/admin",
		"/admin/*"
})
public class AuthenticationFilter implements Filter {

	@Override
	public void init(FilterConfig filterConfig)
			throws ServletException {
	}

	@Override
	public void doFilter(ServletRequest request,
			ServletResponse response,
			FilterChain chain)
					throws IOException, ServletException {

		HttpServletRequest httpRequest =
				(HttpServletRequest) request;

		HttpServletResponse httpResponse =
				(HttpServletResponse) response;

		// Prevent caching of protected responses
		httpResponse.setHeader("Cache-Control",
				"no-cache, no-store, must-revalidate");
		httpResponse.setHeader("Pragma", "no-cache");
		httpResponse.setDateHeader("Expires", 0);

		HttpSession session = httpRequest.getSession(false);

		// Check whether the user is logged in
		if (session == null || session.getAttribute("user") == null) {

			httpResponse.sendRedirect(
					httpRequest.getContextPath() + "/login.jsp");

			return;
		}

		// Continue to the requested resource
		chain.doFilter(request, response);
	}

	@Override
	public void destroy() {
	}
}
