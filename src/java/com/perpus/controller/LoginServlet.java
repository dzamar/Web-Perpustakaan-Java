package com.perpus.controller;

import com.perpus.dao.UserDAO;
import com.perpus.model.User;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO();
    }
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String u = request.getParameter("username");
        String p = request.getParameter("password");
        
        User user = userDAO.checkLogin(u, p);
        
        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("userObj", user);
            
            if ("admin".equals(user.getRole())) {
                response.sendRedirect("buku?action=list");
            } else {
                response.sendRedirect("buku?action=home");
            }
        } else {
            request.setAttribute("errorMessage", "Username atau Password Salah!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if ("logout".equals(action)) {
            HttpSession session = request.getSession(false);
            if(session != null) session.invalidate();
            response.sendRedirect("buku?action=home");
        } else {
            response.sendRedirect("login.jsp");
        }
    }
}