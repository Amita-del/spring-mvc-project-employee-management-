<!DOCTYPE html>
<html>
<head>
<title>Simple Login Form</title>

<style>
body {
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #4e73df, #1cc88a);
	display: flex;
	justify-content: center;
	align-items: center;
	height: 100vh;
	margin: 0;
}

.login-box {
	background: white;
	padding: 40px;
	width: 320px;
	border-radius: 10px;
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
	text-align: center;
	transition: 0.3s ease;
}

.login-box:hover {
	transform: translateY(-5px);
	box-shadow: 0 12px 25px rgba(0, 0, 0, 0.3);
}

h2 {
	margin-bottom: 20px;
	color: #333;
}

.input-box {
	margin-bottom: 20px;
	text-align: left;
}

.input-box label {
	font-size: 14px;
	color: #555;
}

.input-box input {
	width: 100%;
	padding: 10px;
	margin-top: 5px;
	border: 2px solid #ddd;
	border-radius: 5px;
	outline: none;
	transition: 0.3s;
}

.input-box input:focus {
	border-color: #4e73df;
	box-shadow: 0 0 8px rgba(78, 115, 223, 0.4);
}

.login-btn {
	width: 100%;
	padding: 10px;
	background: #4e73df;
	border: none;
	color: white;
	font-size: 16px;
	border-radius: 5px;
	cursor: pointer;
	transition: 0.3s;
}

.login-btn:hover {
	background: #2e59d9;
	transform: scale(1.05);
}

.login-btn:active {
	transform: scale(0.98);
}
</style>
</head>
<body>
	<div class="login-box">
		<h2>Login</h2>
		<form action="authenticate-user" method="post">
			<div class="input-box">
				<label>Username</label> 
				<input type="text" placeholder="Enter username" value="${user}" name="username" required>
			</div>
			<div class="input-box">
				<label>Password</label> 
				<input type="password" placeholder="Enter password" name="password" required>
			</div>
			<button type="submit" class="login-btn">Login</button>
		</form>
		<h5 style="color:red">${msg}</h5>
	</div>	
</body>
</html>