<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<title>Home Page</title>

<style>
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #1cc88a, #4e73df);
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
	color: white;
	text-align: center;
}

.home-box {
	background: rgba(255, 255, 255, 0.15);
	padding: 40px;
	border-radius: 12px;
	backdrop-filter: blur(8px);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
	transition: 0.3s ease;
}

.home-box:hover {
	transform: translateY(-5px);
}

h1 {
	margin-bottom: 10px;
}

p {
	font-size: 18px;
	margin-bottom: 20px;
}

.logout-btn {
	padding: 10px 20px;
	background: white;
	color: #4e73df;
	border: none;
	border-radius: 6px;
	font-size: 16px;
	cursor: pointer;
	transition: 0.3s;
}

.logout-btn:hover {
	background: #f8f9fc;
	transform: scale(1.05);
}
</style>
</head>
<body>

	<div class="home-box">
		<h1>Welcome 🎉</h1>
		<p>Login Successful!</p>
		<button class="logout-btn" onclick="logout()">Logout</button>
	</div>

	<script>
		function logout() {
			window.location.href = "login-form";
		}
	</script>

</body>
</html>