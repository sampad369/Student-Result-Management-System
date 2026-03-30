<!DOCTYPE html>
<html>
<head>
<title>Login</title>
<link rel="stylesheet" href="style.css">
<script src="script.js"></script>
</head>
<body>

<div class="box">
<h2>School Management System</h2>

<form action="LoginServlet" method="post" onsubmit="return validateLogin()">

<select name="role" id="role">
<option value="">Select Role</option>
<option value="admin">Admin</option>
<option value="student">Student</option>
</select>

<input type="text" name="username" id="username" placeholder="Username / Roll No">
<input type="password" name="password" id="password" placeholder="Password">

<button type="submit">Login</button>
</form>

<p>New Student? <a href="register.jsp">Register Here</a></p>

</div>
</body>
</html>