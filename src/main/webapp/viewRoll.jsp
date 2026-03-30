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
<h2>Enter Roll to View Marks</h2>
<form action="ViewMarksServlet" method="post">
<input type="text" name="roll" required>
<button type="submit">View</button>
</form>
</div>
</body>
</html>