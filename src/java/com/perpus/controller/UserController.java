package com.perpus.controller;

import com.perpus.dao.PeminjamanDAO;
import com.perpus.dao.UserDAO;
import com.perpus.model.Peminjaman;
import com.perpus.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/user")
public class UserController extends HttpServlet {
    private UserDAO userDAO;
    private PeminjamanDAO peminjamanDAO;

    public void init() {
        userDAO = new UserDAO();
        peminjamanDAO = new PeminjamanDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        // PERUBAHAN: Jika action null atau kosong, default ke "history"
        if (action == null || action.isEmpty()) action = "history";
        
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("userObj") : null;

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        if ("profile".equals(action)) {
            // TAMPILKAN HALAMAN GANTI PASSWORD
            request.getRequestDispatcher("profil.jsp").forward(request, response);
            
        } else if ("history".equals(action)) {
            // TAMPILKAN HALAMAN RIWAYAT (DEFAULT)
            List<Peminjaman> listPinjaman = peminjamanDAO.getPeminjamanByUserId(user.getId());
            request.setAttribute("listPinjaman", listPinjaman);
            request.getRequestDispatcher("peminjaman-user.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // ... (Bagian doPost tidak berubah, biarkan seperti sebelumnya) ...
        String action = request.getParameter("action");
        if ("changePassword".equals(action)) {
            HttpSession session = request.getSession(false);
            User user = (User) session.getAttribute("userObj");
            if (user != null) {
                String oldPass = request.getParameter("oldPass");
                String newPass = request.getParameter("newPass");
                boolean success = userDAO.changePassword(user.getId(), oldPass, newPass);
                if (success) {
                    request.setAttribute("msg", "Password berhasil diubah!");
                } else {
                    request.setAttribute("error", "Password lama salah!");
                }
                request.getRequestDispatcher("profil.jsp").forward(request, response);
            } else {
                response.sendRedirect("login.jsp");
            }
        }
    }
}