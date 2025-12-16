package com.perpus.dao;

import com.perpus.config.DBConnection;
import com.perpus.model.Peminjaman;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class PeminjamanDAO {

    // 1. Fungsi Pinjam Buku (Dengan Validasi & Transaksi)
    public String pinjamBuku(int userId, int bukuId) {
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false); // Mulai Transaksi

            // A. Cek Stok Buku
            PreparedStatement psStok = con.prepareStatement("SELECT stok FROM buku WHERE id = ?");
            psStok.setInt(1, bukuId);
            ResultSet rsStok = psStok.executeQuery();
            if (rsStok.next()) {
                if (rsStok.getInt("stok") <= 0) return "Stok buku habis!";
            } else {
                return "Buku tidak ditemukan!";
            }

            // B. Cek Apakah User Sedang Pinjam >= 2 Buku
            PreparedStatement psCount = con.prepareStatement("SELECT COUNT(*) FROM peminjaman WHERE user_id = ? AND status = 'dipinjam'");
            psCount.setInt(1, userId);
            ResultSet rsCount = psCount.executeQuery();
            if (rsCount.next() && rsCount.getInt(1) >= 2) {
                return "Anda sudah meminjam 2 buku. Kembalikan dulu!";
            }

            // C. Insert ke Table Peminjaman
            String sqlInsert = "INSERT INTO peminjaman (user_id, buku_id, tanggal_pinjam, status, denda) VALUES (?, ?, ?, 'dipinjam', 0)";
            PreparedStatement psInsert = con.prepareStatement(sqlInsert);
            psInsert.setInt(1, userId);
            psInsert.setInt(2, bukuId);
            psInsert.setDate(3, Date.valueOf(LocalDate.now())); // Tanggal hari ini
            psInsert.executeUpdate();

            // D. Kurangi Stok Buku
            String sqlUpdateStok = "UPDATE buku SET stok = stok - 1 WHERE id = ?";
            PreparedStatement psUpdate = con.prepareStatement(sqlUpdateStok);
            psUpdate.setInt(1, bukuId);
            psUpdate.executeUpdate();

            con.commit(); // Simpan perubahan
            return "success";

        } catch (SQLException e) {
            if (con != null) try { con.rollback(); } catch (SQLException ex) {}
            e.printStackTrace();
            return "Terjadi kesalahan database: " + e.getMessage();
        } finally {
            if (con != null) try { con.close(); } catch (SQLException e) {}
        }
    }

    // 2. Tampilkan Semua Peminjaman (Untuk Admin)
    public List<Peminjaman> getAllPeminjaman() {
        List<Peminjaman> list = new ArrayList<>();
        String sql = "SELECT p.*, u.nama_lengkap, b.judul FROM peminjaman p " +
                     "JOIN users u ON p.user_id = u.id " +
                     "JOIN buku b ON p.buku_id = b.id " +
                     "ORDER BY p.status DESC, p.tanggal_pinjam DESC";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Peminjaman p = new Peminjaman();
                p.setId(rs.getInt("id"));
                p.setNamaUser(rs.getString("nama_lengkap"));
                p.setJudulBuku(rs.getString("judul"));
                p.setTanggalPinjam(rs.getDate("tanggal_pinjam"));
                p.setTanggalKembali(rs.getDate("tanggal_kembali"));
                p.setStatus(rs.getString("status"));
                p.setDenda(rs.getInt("denda"));

                // Hitung estimasi denda realtime jika belum dikembalikan
                if ("dipinjam".equals(p.getStatus())) {
                    long daysBetween = ChronoUnit.DAYS.between(
                        p.getTanggalPinjam().toLocalDate(), LocalDate.now());
                    if (daysBetween > 3) {
                        int telat = (int) daysBetween - 3;
                        p.setDenda(telat * 5000); // Denda 5000 per hari
                    } else {
                        p.setDenda(0);
                    }
                }
                list.add(p);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    // 3. Proses Pengembalian Buku (Admin)
    public void kembalikanBuku(int peminjamanId, int bukuId, int dendaFinal) {
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false);

            // Update Status Peminjaman
            String sqlKembali = "UPDATE peminjaman SET status = 'kembali', tanggal_kembali = ?, denda = ? WHERE id = ?";
            PreparedStatement psKembali = con.prepareStatement(sqlKembali);
            psKembali.setDate(1, Date.valueOf(LocalDate.now()));
            psKembali.setInt(2, dendaFinal);
            psKembali.setInt(3, peminjamanId);
            psKembali.executeUpdate();

            // Kembalikan Stok Buku
            String sqlStok = "UPDATE buku SET stok = stok + 1 WHERE id = ?";
            PreparedStatement psStok = con.prepareStatement(sqlStok);
            psStok.setInt(1, bukuId);
            psStok.executeUpdate();

            con.commit();
        } catch (SQLException e) {
            if (con != null) try { con.rollback(); } catch (SQLException ex) {}
            e.printStackTrace();
        } finally {
            if (con != null) try { con.close(); } catch (SQLException e) {}
        }
    }
    // ... (Kodingan lain di atasnya biarkan saja) ...

    // 4. Ambil Data Peminjaman Khusus User Tertentu (Untuk Halaman Profil)
    public List<Peminjaman> getPeminjamanByUserId(int userId) {
        List<Peminjaman> list = new ArrayList<>();
        // Query: Join User & Buku, tapi filter WHERE user_id = ?
        String sql = "SELECT p.*, u.nama_lengkap, b.judul FROM peminjaman p " +
                     "JOIN users u ON p.user_id = u.id " +
                     "JOIN buku b ON p.buku_id = b.id " +
                     "WHERE p.user_id = ? " +
                     "ORDER BY p.status DESC, p.tanggal_pinjam DESC";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setInt(1, userId); // Set ID User
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Peminjaman p = new Peminjaman();
                p.setId(rs.getInt("id"));
                p.setNamaUser(rs.getString("nama_lengkap"));
                p.setJudulBuku(rs.getString("judul"));
                p.setTanggalPinjam(rs.getDate("tanggal_pinjam"));
                p.setTanggalKembali(rs.getDate("tanggal_kembali"));
                p.setStatus(rs.getString("status"));
                p.setDenda(rs.getInt("denda"));

                // Hitung estimasi denda realtime (Sama seperti admin)
                if ("dipinjam".equals(p.getStatus())) {
                    long daysBetween = ChronoUnit.DAYS.between(
                        p.getTanggalPinjam().toLocalDate(), LocalDate.now());
                    if (daysBetween > 3) {
                        int telat = (int) daysBetween - 3;
                        p.setDenda(telat * 5000);
                    } else {
                        p.setDenda(0);
                    }
                }
                list.add(p);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    // ... (Kodingan lain biarkan saja) ...

    // 4. FITUR UNDO (Batalkan Pengembalian)
    public void batalKembali(int peminjamanId, int bukuId) {
        Connection con = null;
        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false); // Transaksi

            // A. Kembalikan status ke 'dipinjam' dan hapus tanggal kembali
            String sqlUndo = "UPDATE peminjaman SET status = 'dipinjam', tanggal_kembali = NULL, denda = 0 WHERE id = ?";
            PreparedStatement psUndo = con.prepareStatement(sqlUndo);
            psUndo.setInt(1, peminjamanId);
            psUndo.executeUpdate();

            // B. Kurangi Stok Buku lagi (Karena tadi pas dikembalikan stok nambah, sekarang harus dikurangi)
            String sqlStok = "UPDATE buku SET stok = stok - 1 WHERE id = ?";
            PreparedStatement psStok = con.prepareStatement(sqlStok);
            psStok.setInt(1, bukuId);
            psStok.executeUpdate();

            con.commit();
        } catch (SQLException e) {
            if (con != null) try { con.rollback(); } catch (SQLException ex) {}
            e.printStackTrace();
        } finally {
            if (con != null) try { con.close(); } catch (SQLException e) {}
        }
    }
}