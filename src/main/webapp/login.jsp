
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    String errorMessage = (String) request.getAttribute("errorMessage");
    String registered = request.getParameter("registered");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login | Foodify</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Arial, sans-serif;
}

body {
	min-height: 100vh;
	background: #fffaf3;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 30px;
	color: #29231f;
}

.container {
	width: 100%;
	max-width: 1050px;
	min-height: 620px;
	display: grid;
	grid-template-columns: 1fr 1fr;
	background: white;
	border-radius: 22px;
	overflow: hidden;
	box-shadow: 0 15px 55px rgba(70, 45, 20, 0.12);
}

.visual-section {
	background: linear-gradient(rgba(35, 22, 12, 0.35),
		rgba(35, 22, 12, 0.65)),
		url('https://images.unsplash.com/photo-1546549032-9571cd6b27df?auto=format&fit=crop&w=1200&q=85');
	background-size: cover;
	background-position: center;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	padding: 45px;
	color: white;
}

.brand {
	font-size: 30px;
	font-weight: 800;
	letter-spacing: -1px;
}

.brand span {
	color: #ffad35;
}

.visual-content h1 {
	font-size: 43px;
	line-height: 1.2;
	margin-bottom: 18px;
}

.visual-content p {
	font-size: 16px;
	line-height: 1.8;
	color: #f5eee6;
	max-width: 390px;
}

.visual-footer {
	font-size: 13px;
	color: #f0e6dc;
}

.form-section {
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 55px 50px;
}

.login-box {
	width: 100%;
	max-width: 390px;
}

.mobile-brand {
	display: none;
	font-size: 28px;
	font-weight: 800;
	color: #e87516;
	margin-bottom: 30px;
}

.login-box h2 {
	font-size: 31px;
	margin-bottom: 10px;
	color: #29231f;
}

.subtitle {
	color: #817970;
	font-size: 14px;
	margin-bottom: 32px;
}

.message {
	padding: 13px 15px;
	border-radius: 9px;
	margin-bottom: 20px;
	font-size: 13px;
	line-height: 1.5;
}

.error {
	background: #fff0ed;
	color: #c0392b;
	border: 1px solid #ffd5ce;
}

.success {
	background: #eaf8ef;
	color: #21834a;
	border: 1px solid #c8ebd4;
}

.form-group {
	margin-bottom: 22px;
}

.form-group label {
	display: block;
	font-size: 14px;
	font-weight: 600;
	margin-bottom: 9px;
	color: #403831;
}

.form-group input {
	width: 100%;
	height: 50px;
	border: 1px solid #e5ded6;
	border-radius: 9px;
	padding: 0 15px;
	font-size: 14px;
	outline: none;
	background: #fffdfb;
	transition: 0.2s;
}

.form-group input:focus {
	border-color: #ed861f;
	box-shadow: 0 0 0 3px rgba(237, 134, 31, 0.12);
}

.password-wrapper {
	position: relative;
}

.password-wrapper input {
	padding-right: 65px;
}

.toggle-password {
	position: absolute;
	right: 14px;
	top: 50%;
	transform: translateY(-50%);
	border: none;
	background: transparent;
	color: #e87516;
	font-size: 12px;
	font-weight: 700;
	cursor: pointer;
}

.login-button {
	width: 100%;
	height: 51px;
	background: #ed801b;
	border: none;
	border-radius: 9px;
	color: white;
	font-size: 16px;
	font-weight: 700;
	cursor: pointer;
	margin-top: 8px;
	transition: 0.2s;
}

.login-button:hover {
	background: #d96c0d;
	transform: translateY(-1px);
}

.register-link {
	text-align: center;
	margin-top: 27px;
	font-size: 14px;
	color: #77706a;
}

.register-link a {
	color: #e87516;
	font-weight: 700;
	text-decoration: none;
}

.register-link a:hover {
	text-decoration: underline;
}

@media ( max-width : 760px) {
	body {
		padding: 15px;
	}
	.container {
		max-width: 470px;
		min-height: auto;
		grid-template-columns: 1fr;
	}
	.visual-section {
		display: none;
	}
	.form-section {
		padding: 45px 28px;
	}
	.mobile-brand {
		display: block;
	}
	.login-box h2 {
		font-size: 27px;
	}
}

@media ( max-width : 380px) {
	.form-section {
		padding: 35px 20px;
	}
}
</style>
</head>

<body>

	<div class="container">

		<section class="visual-section">

			<div class="brand">
				Food<span>ify.</span>
			</div>

			<div class="visual-content">
				<h1>
					Good food.<br>Good mood.
				</h1>
				<p>Discover delicious meals, explore your favourite restaurants
					and get fresh food delivered to your door.</p>
			</div>

			<div class="visual-footer">Fresh flavours. Happy moments. Every
				day.</div>

		</section>

		<section class="form-section">

			<div class="login-box">

				<div class="mobile-brand">Foodify.</div>

				<h2>Welcome Back!</h2>

				<p class="subtitle">Sign in to continue your delicious journey.
				</p>

				<% if (errorMessage != null) { %>
				<div class="message error">
					<%= escapeHtml(errorMessage) %>
				</div>
				<% } %>

				<% if ("true".equals(registered)) { %>
				<div class="message success">Registration successful! Please
					log in to your account.</div>
				<% } %>

				<form action="<%= request.getContextPath() %>/login" method="post">

					<div class="form-group">
						<label for="email">Email Address</label> <input type="email"
							id="email" name="email" placeholder="Enter your email address"
							maxlength="254" autocomplete="email" required>
					</div>

					<div class="form-group">
						<label for="password">Password</label>

						<div class="password-wrapper">
							<input type="password" id="password" name="password"
								placeholder="Enter your password"
								autocomplete="current-password" required>

							<button type="button" class="toggle-password"
								onclick="togglePassword()">Show</button>
						</div>
					</div>

					<button type="submit" class="login-button">Sign In</button>

				</form>

				<div class="register-link">
					Don't have an account? <a
						href="<%= request.getContextPath() %>/register.jsp"> Create
						Account </a>
				</div>

			</div>

		</section>

	</div>

	<script>
        function togglePassword() {
            const password = document.getElementById("password");
            const button = document.querySelector(".toggle-password");

            if (password.type === "password") {
                password.type = "text";
                button.textContent = "Hide";
            } else {
                password.type = "password";
                button.textContent = "Show";
            }
        }
    </script>

</body>
</html>
