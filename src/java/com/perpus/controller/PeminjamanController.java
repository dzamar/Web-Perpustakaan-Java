package com.perpus.controller;

import com.perpus.dao.PeminjamanDAO;
import com.perpus.model.Peminjaman;
import com.perpus.model.User;
import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/peminjaman")
public class PeminjamanController extends HttpServlet {
    private PeminjamanDAO peminjamanDAO;

    public void init() {
        peminjamanDAO = new PeminjamanDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("userObj") : null;

        // Validasi Login (Harus Login)
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // --- LOGIC 1: USER MEMINJAM BUKU ---
        if ("pinjam".equals(action)) {
            if (!"user".equals(user.getRole())) {
                 response.sendRedirect("index.jsp"); 
                 return;
            }
            int bukuId = Integer.parseInt(request.getParameter("bukuId"));
            String result = peminjamanDAO.pinjamBuku(user.getId(), bukuId);
            
            if ("success".equals(result)) {
                response.sendRedirect("buku?action=home&msg=success");
            } else {
                response.sendRedirect("buku?action=home&err=" + result);
            }

        // --- LOGIC 2: ADMIN MENGEMBALIKAN BUKU (RETURN) ---
        } else if ("kembali".equals(action)) {
            if (!"admin".equals(user.getRole())) return;
            
            int id = Integer.parseInt(request.getParameter("id"));
            int bukuId = Integer.parseInt(request.getParameter("bukuId"));
            int denda = Integer.parseInt(request.getParameter("denda"));
            
            peminjamanDAO.kembalikanBuku(id, bukuId, denda);
            response.sendRedirect("peminjaman?action=list");

        // --- LOGIC 3: ADMIN MEMBATALKAN PENGEMBALIAN (UNDO) ---
        } else if ("undo".equals(action)) {
            if (!"admin".equals(user.getRole())) return;
            
            int id = Integer.parseInt(request.getParameter("id"));
            int bukuId = Integer.parseInt(request.getParameter("bukuId"));
            
            peminjamanDAO.batalKembali(id, bukuId);
            response.sendRedirect("peminjaman?action=list&msg=undo");

        // --- LOGIC 4: ADMIN MELIHAT DAFTAR PEMINJAMAN ---
        } else if ("list".equals(action)) {
            if (!"admin".equals(user.getRole())) {
                response.sendRedirect("index.jsp");
                return;
            }
            List<Peminjaman> list = peminjamanDAO.getAllPeminjaman();
            request.setAttribute("listPeminjaman", list);
            request.getRequestDispatcher("peminjaman-list.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}