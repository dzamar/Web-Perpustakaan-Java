package com.perpus.dao;

import com.perpus.config.DBConnection;
import com.perpus.model.User;
import java.sql.*;

public class UserDAO {
    
    public User checkLogin(String username, String password) {
        User user = null;
        String sql = "SELECT * FROM users WHERE username = ? AND password = ?";
        
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            
            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                user = new User();
                user.setId(rs.getInt("id"));
                user.setUsername(rs.getString("username"));
                user.setNamaLengkap(rs.getString("nama_lengkap"));
                user.setRole(rs.getString("role"));
                // Password tidak perlu disimpan di session demi keamanan
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return user;
    }

    public boolean changePassword(int userId, String oldPass, String newPass) {
        String sqlCheck = "SELECT * FROM users WHERE id = ? AND password = ?";
        String sqlUpdate = "UPDATE users SET password = ? WHERE id = ?";
        
        try (Connection con = DBConnection.getConnection()) {
            PreparedStatement psCheck = con.prepareStatement(sqlCheck);
            psCheck.setInt(1, userId);
            psCheck.setString(2, oldPass);
            ResultSet rs = psCheck.executeQuery();
            
            if (rs.next()) {
                // Password lama benar, lakukan update
                PreparedStatement psUpd = con.prepareStatement(sqlUpdate);
                psUpd.setString(1, newPass);
                psUpd.setInt(2, userId);
                psUpd.executeUpdate();
                return true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}