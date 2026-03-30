package com.sms;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String role=request.getParameter("role");
String username=request.getParameter("username");
String password=request.getParameter("password");

try{
Connection con=DBConnection.getConnection();

if(role.equals("admin")){
PreparedStatement ps=con.prepareStatement(
"select * from admin where username=? and password=?");
ps.setString(1,username);
ps.setString(2,password);
ResultSet rs=ps.executeQuery();

if(rs.next()){
request.getSession().setAttribute("admin",username);
response.sendRedirect("adminDashboard.jsp");
}else{
response.getWriter().println("Invalid Admin Login");
}
}

else if(role.equals("student")){
PreparedStatement ps=con.prepareStatement(
"select * from students where roll_no=? and password=?");
ps.setString(1,username);
ps.setString(2,password);
ResultSet rs=ps.executeQuery();

if(rs.next()){
request.getSession().setAttribute("roll",username);
response.sendRedirect("studentDashboard.jsp");
}else{
response.getWriter().println("Invalid Student Login");
}
}

}catch(Exception e){e.printStackTrace();}
}
}