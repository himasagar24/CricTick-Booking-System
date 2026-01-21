package com.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // 1. Get current session
        HttpSession session = request.getSession(false);
        
        if (session != null) {
            // 2. Clear all attributes (T_list, matches, etc.)
            session.removeAttribute("T_list");
            session.removeAttribute("matches");
            
            // 3. Invalidate the session entirely
            session.invalidate();
        }
        
        // 4. Redirect to login page with a success message
        response.sendRedirect("index.jsp?msg=Logged Out Successfully");
    }
}
