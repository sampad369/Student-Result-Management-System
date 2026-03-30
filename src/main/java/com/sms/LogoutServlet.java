package com.sms;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.*;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

protected void doGet(HttpServletRequest request, HttpServletResponse response)
throws ServletException, IOException {

    // Destroy session
    HttpSession session = request.getSession(false);
    if(session != null){
        session.invalidate();
    }

    // Redirect to login page
    response.sendRedirect("index.jsp");
}
}