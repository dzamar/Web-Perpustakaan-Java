package com.perpus.dao;

import com.perpus.config.DBConnection;
import com.perpus.model.Buku;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BukuDAO {

    public List<Buku> selectAllBuku() {
        List<Buku> bukuList = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement("SELECT * FROM buku")) {
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                bukuList.add(new Buku(
                    rs.getInt("id"), 
                    rs.getString("judul"), 
                    rs.getString("pengarang"), 
                    rs.getInt("stok"),
                    rs.getString("gambar")
                ));
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return bukuList;
    }

    public void insertBuku(Buku buku) throws SQLException {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement("INSERT INTO buku (judul, pengarang, stok, gambar) VALUES (?, ?, ?, ?)")) {
            preparedStatement.setString(1, buku.getJudul());
            preparedStatement.setString(2, buku.getPengarang());
            preparedStatement.setInt(3, buku.getStok());
            preparedStatement.setString(4, buku.getGambar());
            preparedStatement.executeUpdate();
        }
    }

    public boolean updateBuku(Buku buku) throws SQLException {
        boolean rowUpdated;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement("UPDATE buku SET judul = ?, pengarang = ?, stok = ?, gambar = ? WHERE id = ?")) {
            statement.setString(1, buku.getJudul());
            statement.setString(2, buku.getPengarang());
            statement.setInt(3, buku.getStok());
            statement.setString(4, buku.getGambar());
            statement.setInt(5, buku.getId());
            rowUpdated = statement.executeUpdate() > 0;
        }
        return rowUpdated;
    }

    public boolean deleteBuku(int id) throws SQLException {
        boolean rowDeleted;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement("DELETE FROM buku WHERE id = ?")) {
            statement.setInt(1, id);
            rowDeleted = statement.executeUpdate() > 0;
        }
        return rowDeleted;
    }

    public Buku selectBuku(int id) {
        Buku buku = null;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement("SELECT * FROM buku WHERE id =?")) {
            preparedStatement.setInt(1, id);
            ResultSet rs = preparedStatement.executeQuery();
            if (rs.next()) {
                buku = new Buku(
                    rs.getInt("id"), 
                    rs.getString("judul"), 
                    rs.getString("pengarang"), 
                    rs.getInt("stok"),
                    rs.getString("gambar")
                );
            }
        } catch (SQLException e) { e.printStackTrace(); }
        return buku;
    }
}