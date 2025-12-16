package com.perpus.controller;

import com.perpus.dao.LaporanDAO; // <--- Pastikan ini ada
import com.perpus.model.Peminjaman;
import com.perpus.model.User;
import java.io.IOException;
import java.util.List;
import java.util.Map;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/laporan")
public class LaporanController extends HttpServlet {
    private LaporanDAO laporanDAO;

    public void init() {
        laporanDAO = new LaporanDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        User user = (session != null) ? (User) session.getAttribute("userObj") : null;

        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action");
        if (action == null) action = "menu";

        if ("menu".equals(action)) {
            request.getRequestDispatcher("laporan-menu.jsp").forward(request, response);

        } else if ("cetak".equals(action)) {
            String jenis = request.getParameter("jenis");
            Map<String, Integer> stats = laporanDAO.getStatistik();
            request.setAttribute("stats", stats);

            String filter = "all".equals(jenis) ? "" : jenis;
            List<Peminjaman> listData = laporanDAO.getLaporanPeminjaman(filter);
            request.setAttribute("listData", listData);
            
            String judulLaporan = "Laporan Keseluruhan Perpustakaan";
            if("dipinjam".equals(jenis)) judulLaporan = "Laporan Buku Sedang Dipinjam";
            else if("kembali".equals(jenis)) judulLaporan = "Laporan Riwayat Pengembalian";
            request.setAttribute("judulLaporan", judulLaporan);

            request.getRequestDispatcher("laporan-cetak.jsp").forward(request, response);
        }
    }
}