<%@ page import="java.sql.*" %>

<%
ResultSet rs=(ResultSet)request.getAttribute("rs");

int total = rs.getInt("bengali") + rs.getInt("english") +
            rs.getInt("math") + rs.getInt("physics") +
            rs.getInt("chemistry") + rs.getInt("computerscience");

double percentage = total / 6.0;
%>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="style.css">
</head>
<body>
<div class="box">

<h2>Student Result</h2>

<p>Name: <%=rs.getString("name")%></p>
<p>Bengali: <%=rs.getInt("bengali")%></p>
<p>English: <%=rs.getInt("english")%></p>
<p>Math: <%=rs.getInt("math")%></p>
<p>Physics: <%=rs.getInt("physics")%></p>
<p>Chemistry: <%=rs.getInt("chemistry")%></p>
<p>Computer Science: <%=rs.getInt("computerscience")%></p>

<h3>Total: <%=total%></h3>
<h3>Percentage: <%=percentage%>%</h3>

</div>
</body>
</html>