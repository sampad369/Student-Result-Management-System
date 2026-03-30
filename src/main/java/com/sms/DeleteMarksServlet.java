package com.sms;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/DeleteMarksServlet")
public class DeleteMarksServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String roll = request.getParameter("roll");

try{

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
"update students set bengali=NULL, english=NULL, math=NULL, physics=NULL, chemistry=NULL, computerscience=NULL where roll_no=?");

ps.setString(1, roll);

int rows = ps.executeUpdate();

if(rows > 0){
response.sendRedirect("adminDashboard.jsp");
}
else{
response.getWriter().println("Student Not Found");
}

}catch(Exception e){
e.printStackTrace();
}

}
}