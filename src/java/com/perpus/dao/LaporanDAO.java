package com.perpus.dao;

// --- BAGIAN IMPORT INI SANGAT PENTING ---
import com.perpus.config.DBConnection;
import com.perpus.model.Peminjaman;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
// ----------------------------------------

public class LaporanDAO {

    // 1. Ambil Statistik
    public Map<String, Integer> getStatistik() {
        Map<String, Integer> stats = new HashMap<>();
        try (Connection con = DBConnection.getConnection()) {
            if (con == null) return stats; // Cegah error jika koneksi null
            
            // Hitung Total Judul Buku
            PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM buku");
            ResultSet rs1 = ps1.executeQuery();
            if(rs1.next()) stats.put("total_judul", rs1.getInt(1));
            
            // Hitung Total Stok
            PreparedStatement ps2 = con.prepareStatement("SELECT SUM(stok) FROM buku");
            ResultSet rs2 = ps2.executeQuery();
            if(rs2.next()) stats.put("total_stok_tersedia", rs2.getInt(1));

            // Hitung Yang Sedang Dipinjam
            PreparedStatement ps3 = con.prepareStatement("SELECT COUNT(*) FROM peminjaman WHERE status = 'dipinjam'");
            ResultSet rs3 = ps3.executeQuery();
            if(rs3.next()) stats.put("total_dipinjam", rs3.getInt(1));
            
        } catch (SQLException e) { e.printStackTrace(); }
        return stats;
    }

    // 2. Ambil Data Peminjaman untuk Laporan
    public List<Peminjaman> getLaporanPeminjaman(String filterStatus) {
        List<Peminjaman> list = new ArrayList<>();
        String sql = "SELECT p.*, u.nama_lengkap, b.judul FROM peminjaman p " +
                     "JOIN users u ON p.user_id = u.id " +
                     "JOIN buku b ON p.buku_id = b.id ";
        
        if (filterStatus != null && !filterStatus.isEmpty()) {
            sql += "WHERE p.status = '" + filterStatus + "' ";
        }
        
        sql += "ORDER BY p.tanggal_pinjam DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            if (con == null) return list;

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
                list.add(p);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}