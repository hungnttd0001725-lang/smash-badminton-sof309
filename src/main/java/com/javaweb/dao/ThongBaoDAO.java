package com.javaweb.dao;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.ThongBao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class ThongBaoDAO {
    private static final Logger LOGGER = Logger.getLogger(ThongBaoDAO.class.getName());

    public ThongBaoDAO() {
        ensureTableExists();
    }

    private void ensureTableExists() {
        String sql = "IF OBJECT_ID('THONG_BAO', 'U') IS NULL " +
                     "CREATE TABLE THONG_BAO (" +
                     "    MaThongBao INT IDENTITY(1,1) PRIMARY KEY," +
                     "    MaNguoiDung INT NOT NULL," +
                     "    TieuDe NVARCHAR(200) NOT NULL," +
                     "    NoiDung NVARCHAR(MAX) NOT NULL," +
                     "    LoaiThongBao NVARCHAR(50) DEFAULT 'ORDER'," +
                     "    LienKet VARCHAR(500)," +
                     "    DaDoc BIT DEFAULT 0," +
                     "    NgayTao DATETIME DEFAULT GETDATE()," +
                     "    FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung) ON DELETE CASCADE" +
                     ");";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.executeUpdate();
        } catch (SQLException e) {
            LOGGER.log(Level.WARNING, "ensureTableExists THONG_BAO: " + e.getMessage());
        }
    }

    public boolean insertNotification(ThongBao tb) {
        String sql = "INSERT INTO THONG_BAO (MaNguoiDung, TieuDe, NoiDung, LoaiThongBao, LienKet, DaDoc, NgayTao) " +
                     "VALUES (?, ?, ?, ?, ?, 0, GETDATE())";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, tb.getMaNguoiDung());
            ps.setString(2, tb.getTieuDe());
            ps.setString(3, tb.getNoiDung());
            ps.setString(4, tb.getLoaiThongBao() != null ? tb.getLoaiThongBao() : "ORDER");
            ps.setString(5, tb.getLienKet());
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "insertNotification error: " + e.getMessage(), e);
            return false;
        }
    }

    public List<ThongBao> getNotificationsByUserId(int userId) {
        List<ThongBao> list = new ArrayList<>();
        String sql = "SELECT MaThongBao, MaNguoiDung, TieuDe, NoiDung, LoaiThongBao, LienKet, DaDoc, NgayTao " +
                     "FROM THONG_BAO WHERE MaNguoiDung = ? ORDER BY NgayTao DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ThongBao tb = new ThongBao();
                    tb.setMaThongBao(rs.getInt("MaThongBao"));
                    tb.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                    tb.setTieuDe(rs.getString("TieuDe"));
                    tb.setNoiDung(rs.getString("NoiDung"));
                    tb.setLoaiThongBao(rs.getString("LoaiThongBao"));
                    tb.setLienKet(rs.getString("LienKet"));
                    tb.setDaDoc(rs.getBoolean("DaDoc"));
                    tb.setNgayTao(rs.getTimestamp("NgayTao"));
                    list.add(tb);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "getNotificationsByUserId error: " + e.getMessage(), e);
        }
        return list;
    }

    public List<ThongBao> getRecentNotifications(int userId, int limit) {
        List<ThongBao> list = new ArrayList<>();
        String sql = "SELECT TOP (?) * FROM THONG_BAO WHERE MaNguoiDung = ? ORDER BY NgayTao DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, limit);
            ps.setInt(2, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ThongBao tb = new ThongBao();
                    tb.setMaThongBao(rs.getInt("MaThongBao"));
                    tb.setMaNguoiDung(rs.getInt("MaNguoiDung"));
                    tb.setTieuDe(rs.getString("TieuDe"));
                    tb.setNoiDung(rs.getString("NoiDung"));
                    tb.setLoaiThongBao(rs.getString("LoaiThongBao"));
                    tb.setLienKet(rs.getString("LienKet"));
                    tb.setDaDoc(rs.getBoolean("DaDoc"));
                    tb.setNgayTao(rs.getTimestamp("NgayTao"));
                    list.add(tb);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "getRecentNotifications error: " + e.getMessage(), e);
        }
        return list;
    }

    public int getUnreadCount(int userId) {
        String sql = "SELECT COUNT(*) FROM THONG_BAO WHERE MaNguoiDung = ? AND DaDoc = 0";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "getUnreadCount error: " + e.getMessage(), e);
        }
        return 0;
    }

    public boolean markAsRead(int notificationId, int userId) {
        String sql = "UPDATE THONG_BAO SET DaDoc = 1 WHERE MaThongBao = ? AND MaNguoiDung = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, notificationId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "markAsRead error: " + e.getMessage(), e);
            return false;
        }
    }

    public boolean markAllAsRead(int userId) {
        String sql = "UPDATE THONG_BAO SET DaDoc = 1 WHERE MaNguoiDung = ? AND DaDoc = 0";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "markAllAsRead error: " + e.getMessage(), e);
            return false;
        }
    }

    public boolean deleteNotification(int notificationId, int userId) {
        String sql = "DELETE FROM THONG_BAO WHERE MaThongBao = ? AND MaNguoiDung = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, notificationId);
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "deleteNotification error: " + e.getMessage(), e);
            return false;
        }
    }
}
