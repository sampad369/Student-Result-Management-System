package com.sms;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/AddMarksServlet")
public class AddMarksServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String roll = request.getParameter("roll");

int bengali = Integer.parseInt(request.getParameter("bengali"));
int english = Integer.parseInt(request.getParameter("english"));
int math = Integer.parseInt(request.getParameter("math"));
int physics = Integer.parseInt(request.getParameter("physics"));
int chemistry = Integer.parseInt(request.getParameter("chemistry"));
int computerscience = Integer.parseInt(request.getParameter("computerscience"));

try {

Connection con = DBConnection.getConnection();

PreparedStatement ps = con.prepareStatement(
"update students set bengali=?, english=?, math=?, physics=?, chemistry=?, computerscience=? where roll_no=?");

ps.setInt(1, bengali);
ps.setInt(2, english);
ps.setInt(3, math);
ps.setInt(4, physics);
ps.setInt(5, chemistry);
ps.setInt(6, computerscience);
ps.setString(7, roll);

int rows = ps.executeUpdate();

if(rows > 0){
response.sendRedirect("adminDashboard.jsp");
}else{
response.getWriter().println("Student Not Found");
}

} catch(Exception e){
e.printStackTrace();
}

}
}