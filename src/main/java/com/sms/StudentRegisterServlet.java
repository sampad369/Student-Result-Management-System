package com.sms;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/StudentRegisterServlet")
public class StudentRegisterServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String name=request.getParameter("name");
String roll=request.getParameter("roll");
String password=request.getParameter("password");

try{
Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"insert into students (roll_no,name,password) values (?,?,?)");

ps.setString(1,roll);
ps.setString(2,name);
ps.setString(3,password);

ps.executeUpdate();
response.sendRedirect("index.jsp");

}catch(Exception e){e.printStackTrace();}
}
}
