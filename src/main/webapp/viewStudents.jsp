<%@ page import="java.sql.*,com.sms.DBConnection" %>

<%
Connection con=DBConnection.getConnection();
Statement st=con.createStatement();
ResultSet rs=st.executeQuery("select roll_no,name from students");
%>

<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="style.css">
</head>
<body>

<div class="box">
<h2>All Students</h2>

<table border="1" width="100%">
<tr>
<th>Roll</th>
<th>Name</th>
</tr>

<%
while(rs.next()){
%>
<tr>
<td><%=rs.getString("roll_no")%></td>
<td><%=rs.getString("name")%></td>
</tr>
<%
}
%>

</table>

</div>
</body>
</html>