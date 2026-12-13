
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Create Account | Foodify</title>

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
	max-width: 1100px;
	min-height: 700px;
	display: grid;
	grid-template-columns: 0.9fr 1.1fr;
	background: white;
	border-radius: 22px;
	overflow: hidden;
	box-shadow: 0 15px 55px rgba(70, 45, 20, 0.12);
}

.visual-section {
	background: linear-gradient(rgba(35, 22, 12, 0.35),
		rgba(35, 22, 12, 0.68)),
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
	font-size: 42px;
	line-height: 1.2;
	margin-bottom: 18px;
}

.visual-content p {
	font-size: 16px;
	line-height: 1.8;
	color: #f5eee6;
}

.visual-footer {
	font-size: 13px;
	color: #f0e6dc;
}

.form-section {
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 40px 55px;
}

.register-box {
	width: 100%;
	max-width: 420px;
}

.mobile-brand {
	display: none;
	font-size: 28px;
	font-weight: 800;
	color: #e87516;
	margin-bottom: 25px;
}

.register-box h2 {
	font-size: 30px;
	margin-bottom: 9px;
}

.subtitle {
	color: #817970;
	font-size: 14px;
	margin-bottom: 27px;
	line-height: 1.6;
}

.form-group {
	margin-bottom: 17px;
}

.form-group label {
	display: block;
	font-size: 14px;
	font-weight: 600;
	margin-bottom: 8px;
	color: #403831;
}

.form-group input {
	width: 100%;
	height: 47px;
	border: 1px solid #e5ded6;
	border-radius: 9px;
	padding: 0 14px;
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
	right: 13px;
	top: 50%;
	transform: translateY(-50%);
	border: none;
	background: transparent;
	color: #e87516;
	font-size: 12px;
	font-weight: 700;
	cursor: pointer;
}

.strength-container {
	margin-top: 9px;
}

.strength-track {
	height: 5px;
	background: #eee8e1;
	border-radius: 10px;
	overflow: hidden;
}

.strength-bar {
	height: 100%;
	width: 0;
	background: #e74c3c;
	transition: 0.3s;
}

.strength-text {
	display: block;
	font-size: 11px;
	color: #817970;
	margin-top: 5px;
}

.password-help {
	font-size: 11px;
	color: #817970;
	margin-top: 7px;
	line-height: 1.5;
}

.terms {
	display: flex;
	align-items: flex-start;
	gap: 9px;
	margin: 19px 0;
	font-size: 12px;
	color: #716960;
	line-height: 1.6;
}

.terms input {
	margin-top: 3px;
	accent-color: #ed801b;
}

.register-button {
	width: 100%;
	height: 50px;
	background: #ed801b;
	border: none;
	border-radius: 9px;
	color: white;
	font-size: 16px;
	font-weight: 700;
	cursor: pointer;
	transition: 0.2s;
}

.register-button:hover {
	background: #d96c0d;
	transform: translateY(-1px);
}

.login-link {
	text-align: center;
	margin-top: 23px;
	font-size: 14px;
	color: #77706a;
}

.login-link a {
	color: #e87516;
	font-weight: 700;
	text-decoration: none;
}

.login-link a:hover {
	text-decoration: underline;
}

@media ( max-width : 760px) {
	body {
		padding: 15px;
	}
	.container {
		max-width: 480px;
		grid-template-columns: 1fr;
		min-height: auto;
	}
	.visual-section {
		display: none;
	}
	.form-section {
		padding: 35px 25px;
	}
	.mobile-brand {
		display: block;
	}
	.register-box h2 {
		font-size: 26px;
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
					Your favourite food,<br>just a click away.
				</h1>

				<p>Join Foodify and explore amazing restaurants, delicious
					dishes and convenient food delivery. Your next favourite meal is
					waiting for you!</p>
			</div>

			<div class="visual-footer">Made for food lovers. Delivered with
				love.</div>

		</section>

		<section class="form-section">

			<div class="register-box">

				<div class="mobile-brand">Foodify.</div>

				<h2>Create Account</h2>

				<p class="subtitle">Sign up and start exploring delicious food.
				</p>

				<form action="<%= request.getContextPath() %>/register"
					method="post" onsubmit="return validateRegistration()">

					<div class="form-group">
						<label for="name">Full Name</label> <input type="text" id="name"
							name="name" placeholder="Enter your full name" minlength="2"
							maxlength="100" pattern="[A-Za-z .'-]+" autocomplete="name"
							required>
					</div>

					<div class="form-group">
						<label for="email">Email Address</label> <input type="email"
							id="email" name="email" placeholder="Enter your email"
							maxlength="254" autocomplete="email" required>
					</div>

					<div class="form-group">
						<label for="phone">Phone Number</label> <input type="tel"
							id="phone" name="phone"
							placeholder="Enter 10-digit mobile number"
							pattern="[6-9][0-9]{9}" maxlength="10" minlength="10"
							inputmode="numeric" autocomplete="tel" required>
					</div>

					<div class="form-group">
						<label for="password">Password</label>

						<div class="password-wrapper">
							<input type="password" id="password" name="password"
								placeholder="Create a strong password" minlength="8"
								maxlength="72" autocomplete="new-password" required>

							<button type="button" class="toggle-password"
								onclick="togglePassword('password', this)">Show</button>
						</div>

						<div class="strength-container">
							<div class="strength-track">
								<div class="strength-bar" id="strengthBar"></div>
							</div>

							<span class="strength-text" id="strengthText"> Password
								strength </span>
						</div>

						<p class="password-help">Use at least 8 characters with
							uppercase, lowercase, a number and a special character.</p>
					</div>

					<div class="form-group">
						<label for="confirmPassword">Confirm Password</label>

						<div class="password-wrapper">
							<input type="password" id="confirmPassword"
								placeholder="Re-enter your password" autocomplete="new-password"
								required>

							<button type="button" class="toggle-password"
								onclick="togglePassword('confirmPassword', this)">Show
							</button>
						</div>
					</div>

					<label class="terms"> <input type="checkbox" id="terms"
						required> <span> I agree to the Foodify terms and
							conditions. </span>
					</label>

					<button type="submit" class="register-button">Create My
						Account</button>

				</form>

				<div class="login-link">
					Already have an account? <a
						href="<%= request.getContextPath() %>/login.jsp"> Sign In </a>
				</div>

			</div>

		</section>

	</div>

	<script>
        const passwordInput = document.getElementById("password");

        passwordInput.addEventListener("input", updatePasswordStrength);

        function togglePassword(id, button) {
            const input = document.getElementById(id);

            if (input.type === "password") {
                input.type = "text";
                button.textContent = "Hide";
            } else {
                input.type = "password";
                button.textContent = "Show";
            }
        }

        function updatePasswordStrength() {
            const password = passwordInput.value;
            const bar = document.getElementById("strengthBar");
            const text = document.getElementById("strengthText");

            let score = 0;

            if (password.length >= 8) score++;
            if (/[A-Z]/.test(password)) score++;
            if (/[a-z]/.test(password)) score++;
            if (/[0-9]/.test(password)) score++;
            if (/[^A-Za-z0-9]/.test(password)) score++;

            const widths = ["0%", "20%", "40%", "60%", "80%", "100%"];
            const labels = [
                "Password strength",
                "Very weak",
                "Weak",
                "Fair",
                "Good",
                "Strong"
            ];

            bar.style.width = widths[score];
            text.textContent = labels[score];

            const strengthColors = [
                "#eee8e1",
                "#e74c3c",
                "#e67e22",
                "#f1c40f",
                "#27ae60",
                "#16864a"
            ];

            bar.style.background = strengthColors[score];
        }

        function validateRegistration() {
            const password = document.getElementById("password").value;
            const confirmPassword =
                document.getElementById("confirmPassword").value;

            if (password !== confirmPassword) {
                alert("Passwords do not match. Please try again.");
                return false;
            }

            if (password.length < 8 ||
                !/[A-Z]/.test(password) ||
                !/[a-z]/.test(password) ||
                !/[0-9]/.test(password) ||
                !/[^A-Za-z0-9]/.test(password)) {

                alert("Password must contain uppercase, lowercase, number and special character.");
                return false;
            }

            return true;
        }
    </script>

</body>
</html>
