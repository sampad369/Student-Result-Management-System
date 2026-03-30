<%
if(session.getAttribute("admin")==null){
response.sendRedirect("index.jsp");
}
String roll=(String)request.getAttribute("roll");
%>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="style.css">
</head>
<body>

<div class="box">
<h2>Add Marks</h2>

<form action="AddMarksServlet" method="post">

<input type="hidden" name="roll" value="<%=roll%>">
<p><b>Roll: <%=roll%></b></p>

<input type="number" name="bengali" placeholder="Bengali" required>
<input type="number" name="english" placeholder="English" required>
<input type="number" name="math" placeholder="Math" required>
<input type="number" name="physics" placeholder="Physics" required>
<input type="number" name="chemistry" placeholder="Chemistry" required>
<input type="number" name="computerscience" placeholder="Computer Science" required>

<button type="submit">Save</button>

</form>

</div>
</body>
</html>