package com.perpus.controller;

import com.perpus.dao.BukuDAO;
import com.perpus.model.Buku;
import com.perpus.model.User;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/buku")
public class BukuController extends HttpServlet {
    private BukuDAO bukuDAO;

    public void init() {
        bukuDAO = new BukuDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if(action == null) action = "home";

        try {
            switch (action) {
                case "new":
                    checkAuth(request, response);
                    showNewForm(request, response);
                    break;
                case "insert":
                    checkAuth(request, response);
                    insertBuku(request, response);
                    break;
                case "delete":
                    checkAuth(request, response);
                    deleteBuku(request, response);
                    break;
                case "edit":
                    checkAuth(request, response);
                    showEditForm(request, response);
                    break;
                case "update":
                    checkAuth(request, response);
                    updateBuku(request, response);
                    break;
                case "list":
                    checkAuth(request, response);
                    listBuku(request, response);
                    break;
                case "home":
                default:
                    showLandingPage(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }

    private void checkAuth(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userObj") == null) {
            response.sendRedirect("login.jsp");
            throw new ServletException("Unauthorized");
        }
    }

    private void showLandingPage(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException, ServletException {
        List<Buku> listBuku = bukuDAO.selectAllBuku();
        request.setAttribute("listBuku", listBuku);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }

    private void listBuku(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException, ServletException {
        List<Buku> listBuku = bukuDAO.selectAllBuku();
        request.setAttribute("listBuku", listBuku);
        request.getRequestDispatcher("buku-list.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("buku-form.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Buku existingBuku = bukuDAO.selectBuku(id);
        request.setAttribute("buku", existingBuku);
        request.getRequestDispatcher("buku-form.jsp").forward(request, response);
    }

    private void insertBuku(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        String judul = request.getParameter("judul");
        String pengarang = request.getParameter("pengarang");
        String stokStr = request.getParameter("stok");
        String gambar = request.getParameter("gambar");

        if (judul == null || judul.trim().isEmpty() || stokStr == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,"Data tidak lengkap");
            return;
        }

        int stok = Integer.parseInt(stokStr);
        Buku newBuku = new Buku(0, judul, pengarang, stok, gambar);
        bukuDAO.insertBuku(newBuku);
        response.sendRedirect("buku?action=list");
    }

    private void updateBuku(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String judul = request.getParameter("judul");
        String pengarang = request.getParameter("pengarang");
        int stok = Integer.parseInt(request.getParameter("stok"));
        String gambar = request.getParameter("gambar");

        Buku book = new Buku(id, judul, pengarang, stok, gambar);
        bukuDAO.updateBuku(book);
        response.sendRedirect("buku?action=list");
    }

    private void deleteBuku(HttpServletRequest request, HttpServletResponse response) throws SQLException, IOException {
        try {
            int id = Integer.parseInt(request.getParameter("id"));
            bukuDAO.deleteBuku(id);
            response.sendRedirect("buku?action=list");
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST,"ID tidak valid");
        }
    }
}