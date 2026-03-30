package com.sms;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;
import java.sql.*;

@WebServlet("/CheckRollServlet")
public class CheckRollServlet extends HttpServlet {

protected void doPost(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

String roll=request.getParameter("roll");

try{
Connection con=DBConnection.getConnection();

PreparedStatement ps=con.prepareStatement(
"select * from students where roll_no=?");
ps.setString(1,roll);

ResultSet rs=ps.executeQuery();

if(rs.next()){
request.setAttribute("roll",roll);
request.getRequestDispatcher("addMarksForm.jsp")
.forward(request,response);
}else{
response.getWriter().println("Student Not Found");
}

}catch(Exception e){e.printStackTrace();}
}
}