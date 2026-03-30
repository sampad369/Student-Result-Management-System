<%@ page import="java.sql.*,com.sms.DBConnection" %>

<%
String roll = (String)session.getAttribute("roll");

if(roll == null){
    response.sendRedirect("index.jsp");
}

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
"select * from students where roll_no=?");

ps.setString(1, roll);

ResultSet rs = ps.executeQuery();

if(rs.next()){

int bengali = rs.getInt("bengali");
int english = rs.getInt("english");
int math = rs.getInt("math");
int physics = rs.getInt("physics");
int chemistry = rs.getInt("chemistry");
int cs = rs.getInt("computerscience");

int total = bengali + english + math + physics + chemistry + cs;
double percentage = total / 6.0;
%>

<!DOCTYPE html>
<html>
<head>
<title>Student Dashboard</title>
<link rel="stylesheet" href="style.css">
</head>
<body>

<div class="box">

<h2>Student Dashboard</h2>

<p><b>Name:</b> <%= rs.getString("name") %></p>
<p><b>Roll No:</b> <%= roll %></p>

<hr>

<p>Bengali: <%= bengali %></p>
<p>English: <%= english %></p>
<p>Math: <%= math %></p>
<p>Physics: <%= physics %></p>
<p>Chemistry: <%= chemistry %></p>
<p>Computer Science: <%= cs %></p>

<hr>

<h3>Total Marks: <%= total %></h3>
<h3>Percentage: <%= percentage %> %</h3>

<a href="LogoutServlet">Logout</a>

</div>

</body>
</html>

<%
}
else{
out.println("No record found.");
}
%>