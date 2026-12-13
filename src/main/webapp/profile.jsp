
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.foodify.model.User"%>

<%
    User user = (User) request.getAttribute("user");

    String context = request.getContextPath();

    String updated = request.getParameter("updated");
    String error = request.getParameter("error");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>My Profile | Foodify</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f7f9f7;
	color: #173f35;
}

/* Navbar */
.navbar {
	background: #ffffff;
	padding: 18px 8%;
	display: flex;
	justify-content: space-between;
	align-items: center;
	border-bottom: 1px solid #e5ebe6;
	box-shadow: 0 2px 12px rgba(0, 0, 0, 0.03);
}

.logo {
	font-size: 29px;
	font-weight: 800;
	color: #173f35;
	text-decoration: none;
}

.nav-links {
	display: flex;
	gap: 23px;
	align-items: center;
}

.nav-links a {
	color: #355c4e;
	text-decoration: none;
	font-size: 14px;
	font-weight: 650;
	transition: color 0.2s;
}

.nav-links a:hover {
	color: #729b7d;
}

/* Page Header */
.page-header {
	background: linear-gradient(120deg, #102f28, #245d49);
	color: white;
	text-align: center;
	padding: 55px 20px;
}

.page-header h1 {
	font-size: 34px;
	margin-bottom: 12px;
}

.page-header p {
	color: #dce9df;
	font-size: 15px;
	line-height: 1.7;
}

/* Main Container */
.container {
	max-width: 720px;
	margin: 42px auto;
	padding: 0 20px;
}

.profile-card {
	background: #ffffff;
	padding: 35px;
	border-radius: 15px;
	border: 1px solid #e7eee8;
	box-shadow: 0 6px 22px rgba(20, 55, 40, 0.05);
}

.section-title {
	font-size: 21px;
	color: #173f35;
	margin-bottom: 10px;
}

.subtitle {
	color: #68796f;
	font-size: 14px;
	margin-bottom: 25px;
	line-height: 1.7;
}

/* Messages */
.message {
	padding: 13px 15px;
	border-radius: 8px;
	margin-bottom: 20px;
	font-size: 14px;
	line-height: 1.6;
}

.success {
	background: #e7f3e9;
	color: #216b35;
	border: 1px solid #cce5d0;
}

.error {
	background: #fdecec;
	color: #b42318;
	border: 1px solid #f5cccc;
}

/* Profile Information */
.profile-info {
	background: #f5f8f5;
	border: 1px solid #e4ece5;
	padding: 23px;
	border-radius: 11px;
	margin-bottom: 32px;
}

.profile-info p {
	margin-bottom: 16px;
	font-size: 14px;
	color: #566d60;
	line-height: 1.6;
	overflow-wrap: anywhere;
}

.profile-info p:last-child {
	margin-bottom: 0;
}

.profile-info strong {
	display: inline-block;
	min-width: 85px;
	color: #173f35;
}

/* Edit Profile */
.edit-title {
	font-size: 21px;
	color: #173f35;
	margin-bottom: 22px;
}

.form-group {
	margin-bottom: 20px;
}

label {
	display: block;
	margin-bottom: 9px;
	font-size: 14px;
	font-weight: 650;
	color: #355c4e;
}

input {
	width: 100%;
	padding: 13px 14px;
	border: 1px solid #dce5dd;
	border-radius: 8px;
	font-size: 14px;
	font-family: inherit;
	color: #173f35;
	background: #ffffff;
	transition: border 0.2s, box-shadow 0.2s;
}

input:focus {
	outline: none;
	border-color: #39745a;
	box-shadow: 0 0 0 3px rgba(57, 116, 90, 0.10);
}

/* Save Button */
button {
	width: 100%;
	padding: 14px;
	border: none;
	border-radius: 8px;
	background: #173f35;
	color: white;
	font-size: 15px;
	font-weight: 700;
	font-family: inherit;
	cursor: pointer;
	transition: background 0.2s;
}

button:hover {
	background: #245d49;
}

/* Back Link */
.back-link {
	display: inline-block;
	margin-top: 25px;
	color: #245d49;
	font-size: 14px;
	font-weight: 650;
	text-decoration: none;
}

.back-link:hover {
	color: #173f35;
	text-decoration: underline;
}

/* Footer */
.footer {
	text-align: center;
	background: #102f28;
	color: #e2ebe4;
	padding: 25px;
	margin-top: 55px;
	font-size: 13px;
}

/* Responsive */
@media ( max-width : 650px) {
	.navbar {
		flex-direction: column;
		gap: 16px;
		padding: 18px 5%;
	}
	.nav-links {
		flex-wrap: wrap;
		justify-content: center;
		gap: 15px;
	}
	.page-header h1 {
		font-size: 28px;
	}
	.container {
		margin: 28px auto;
	}
	.profile-card {
		padding: 23px 19px;
	}
	.profile-info {
		padding: 18px;
	}
}
</style>
</head>

<body>

	<!-- Navbar -->

	<nav class="navbar">

		<a href="<%= context %>/restaurants" class="logo"> Foodify </a>

		<div class="nav-links">

			<a href="<%= context %>/restaurants">Home</a> <a
				href="<%= context %>/my-orders">My Orders</a> <a
				href="<%= context %>/my-favorites">My Favourites</a> <a
				href="<%= context %>/help.jsp">Help</a> <a
				href="<%= context %>/logout">Logout</a>

		</div>

	</nav>

	<!-- Page Header -->

	<section class="page-header">

		<h1>My Profile</h1>

		<p>View and manage your personal information.</p>

	</section>

	<!-- Main Content -->

	<div class="container">

		<div class="profile-card">

			<% if (user != null) { %>

			<!-- Success Message -->

			<% if ("true".equals(updated)) { %>

			<div class="message success">Profile updated successfully!</div>

			<% } %>

			<!-- Error Messages -->

			<% if ("empty".equals(error)) { %>

			<div class="message error">Please fill in all fields.</div>

			<% } else if ("email".equals(error)) { %>

			<div class="message error">Please enter a valid email address.
			</div>

			<% } else if ("failed".equals(error)) { %>

			<div class="message error">Unable to update profile. Email may
				already exist.</div>

			<% } %>

			<!-- Profile Information -->

			<h2 class="section-title">Personal Information</h2>

			<p class="subtitle">Your registered account details are displayed
				below.</p>

			<div class="profile-info">

				<p>
					<strong>Name:</strong>
					<%= user.getName() %>
				</p>

				<p>
					<strong>Email:</strong>
					<%= user.getEmail() %>
				</p>

				<p>
					<strong>Phone:</strong>
					<%= user.getPhone() == null ? "" : user.getPhone() %>
				</p>

				<p>
					<strong>Role:</strong>
					<%= user.getRole() %>
				</p>

			</div>

			<!-- Customer Edit Profile Form -->

			<% if ("customer".equalsIgnoreCase(user.getRole())) { %>

			<h2 class="edit-title">Edit Profile</h2>

			<form action="<%= context %>/update-profile" method="post">

				<div class="form-group">

					<label for="name">Full Name</label> <input type="text" id="name"
						name="name"
						value="<%= user.getName() == null ? "" : user.getName() %>"
						maxlength="100" required>

				</div>

				<div class="form-group">

					<label for="email">Email Address</label> <input type="email"
						id="email" name="email"
						value="<%= user.getEmail() == null ? "" : user.getEmail() %>"
						maxlength="100" required>

				</div>

				<div class="form-group">

					<label for="phone">Phone Number</label> <input type="tel"
						id="phone" name="phone"
						value="<%= user.getPhone() == null ? "" : user.getPhone() %>"
						maxlength="15" required>

				</div>

				<button type="submit">Save Profile Changes</button>

			</form>

			<% } %>

			<% } else { %>

			<h2 class="section-title">Profile Unavailable</h2>

			<p class="subtitle">Profile information is unavailable. Please
				log in again.</p>

			<% } %>

			<a href="<%= context %>/restaurants" class="back-link"> ← Back to
				Restaurants </a>

		</div>

	</div>

	<!-- Footer -->

	<footer class="footer"> © 2026 Foodify. Discover good food.
		Celebrate every bite. </footer>

</body>
</html>
