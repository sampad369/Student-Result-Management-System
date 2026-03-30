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
<h2>Admin Dashboard</h2>

<a href="enterRoll.jsp">Add Marks</a>
<a href="viewRoll.jsp">View Marks</a>
<a href="deleteRoll.jsp">Delete Marks</a>
<a href="viewStudents.jsp">View Students</a>
<a href="LogoutServlet">Logout</a>

</div>
</body>
</html>