<!DOCTYPE html>
<html>
<head>
<title>Register</title>
<link rel="stylesheet" href="style.css">
<script src="script.js"></script>
</head>
<body>

<div class="box">
<h2>Student Registration</h2>

<form action="StudentRegisterServlet" method="post" onsubmit="return validateRegister()">

<input type="text" name="name" id="name" placeholder="Name">
<input type="text" name="roll" id="roll" placeholder="Roll No">
<input type="password" name="password" id="regpass" placeholder="Password">

<button type="submit">Register</button>

</form>

<a href="index.jsp">Back to Login</a>

</div>
</body>
</html>