<%
if(session.getAttribute("admin")==null){
response.sendRedirect("index.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="style.css">
</head>
<body>

<div class="box">
<h2>Enter Roll to Add Marks</h2>

<form action="CheckRollServlet" method="post">
<input type="text" name="roll" required>
<button type="submit">Next</button>
</form>

<a href="adminDashboard.jsp">Back</a>

</div>
</body>
</html>