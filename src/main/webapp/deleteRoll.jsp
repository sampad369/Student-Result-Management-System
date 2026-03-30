<%
if(session.getAttribute("admin")==null){
response.sendRedirect("index.jsp");
}
%>

<!DOCTYPE html>
<html>
<head>
<title>Delete Marks</title>
<link rel="stylesheet" href="style.css">
<script src="js/script.js"></script>
</head>
<body>

<div class="box">
<h2>Delete Student Marks</h2>

<form action="DeleteMarksServlet" method="post" onsubmit="return confirmDelete()">

<input type="text" name="roll" placeholder="Enter Roll No" required>

<button type="submit">Delete</button>

</form>

<a href="adminDashboard.jsp">Back</a>

</div>

</body>
</html>