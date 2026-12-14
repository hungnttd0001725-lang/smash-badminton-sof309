package com.javaweb.dao;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.LogHeThong;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

public class LogHeThongDAO {
    private static final Logger LOGGER = Logger.getLogger(LogHeThongDAO.class.getName());

    public LogHeThongDAO() {
        ensureTableExists();
    }

    private void ensureTableExists() {
        String sql = "IF OBJECT_ID('LOG_HE_THONG', 'U') IS NULL " +
                     "CREATE TABLE LOG_HE_THONG (" +
                     "    MaLog INT IDENTITY(1,1) PRIMARY KEY," +
                     "    MaNguoiDung INT," +
                     "    HanhDong NVARCHAR(MAX) NOT NULL," +
                     "    BangTacDong VARCHAR(100)," +
                     "    ThoiGian DATETIME DEFAULT GETDATE()," +
                     "    FOREIGN KEY (MaNguoiDung) REFERENCES NGUOI_DUNG(MaNguoiDung)" +
                     ");";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.executeUpdate();
        } catch (SQLException e) {
            LOGGER.log(Level.WARNING, "ensureTableExists LOG_HE_THONG: " + e.getMessage());
        }
    }

    public boolean insertLog(Integer userId, String action, String targetTable) {
        String sql = "INSERT INTO LOG_HE_THONG (MaNguoiDung, HanhDong, BangTacDong, ThoiGian) VALUES (?, ?, ?, GETDATE())";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            if (userId != null && userId > 0) {
                ps.setInt(1, userId);
            } else {
                ps.setNull(1, java.sql.Types.INTEGER);
            }
            ps.setString(2, action);
            ps.setString(3, targetTable);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "insertLog error: " + e.getMessage(), e);
            return false;
        }
    }

    public List<LogHeThong> getAllLogs(int limit, int offset) {
        List<LogHeThong> list = new ArrayList<>();
        String sql = "SELECT MaLog, MaNguoiDung, HanhDong, BangTacDong, ThoiGian FROM LOG_HE_THONG ORDER BY ThoiGian DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, Math.max(0, offset));
            ps.setInt(2, limit > 0 ? limit : 20);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LogHeThong log = new LogHeThong();
                    log.setMaLog(rs.getInt("MaLog"));
                    int uid = rs.getInt("MaNguoiDung");
                    log.setMaNguoiDung(rs.wasNull() ? null : uid);
                    log.setHanhDong(rs.getString("HanhDong"));
                    log.setBangTacDong(rs.getString("BangTacDong"));
                    log.setThoiGian(rs.getTimestamp("ThoiGian"));
                    list.add(log);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "getAllLogs error: " + e.getMessage(), e);
        }
        return list;
    }

    public int countAllLogs() {
        String sql = "SELECT COUNT(*) FROM LOG_HE_THONG";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return rs.getInt(1);
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "countAllLogs error: " + e.getMessage(), e);
        }
        return 0;
    }

    public List<LogHeThong> searchLogs(String keyword, String targetTable, String fromDate, String toDate, int limit, int offset) {
        List<LogHeThong> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT MaLog, MaNguoiDung, HanhDong, BangTacDong, ThoiGian FROM LOG_HE_THONG WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND HanhDong LIKE ? ");
            params.add("%" + keyword.trim() + "%");
        }
        if (targetTable != null && !targetTable.trim().isEmpty() && !"ALL".equalsIgnoreCase(targetTable)) {
            sql.append("AND BangTacDong = ? ");
            params.add(targetTable.trim());
        }
        if (fromDate != null && !fromDate.trim().isEmpty()) {
            sql.append("AND ThoiGian >= ? ");
            params.add(fromDate.trim() + " 00:00:00");
        }
        if (toDate != null && !toDate.trim().isEmpty()) {
            sql.append("AND ThoiGian <= ? ");
            params.add(toDate.trim() + " 23:59:59");
        }

        sql.append("ORDER BY ThoiGian DESC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY");
        params.add(Math.max(0, offset));
        params.add(limit > 0 ? limit : 20);

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    LogHeThong log = new LogHeThong();
                    log.setMaLog(rs.getInt("MaLog"));
                    int uid = rs.getInt("MaNguoiDung");
                    log.setMaNguoiDung(rs.wasNull() ? null : uid);
                    log.setHanhDong(rs.getString("HanhDong"));
                    log.setBangTacDong(rs.getString("BangTacDong"));
                    log.setThoiGian(rs.getTimestamp("ThoiGian"));
                    list.add(log);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "searchLogs error: " + e.getMessage(), e);
        }
        return list;
    }

    public int countSearchLogs(String keyword, String targetTable, String fromDate, String toDate) {
        StringBuilder sql = new StringBuilder("SELECT COUNT(*) FROM LOG_HE_THONG WHERE 1=1 ");
        List<Object> params = new ArrayList<>();

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND HanhDong LIKE ? ");
            params.add("%" + keyword.trim() + "%");
        }
        if (targetTable != null && !targetTable.trim().isEmpty() && !"ALL".equalsIgnoreCase(targetTable)) {
            sql.append("AND BangTacDong = ? ");
            params.add(targetTable.trim());
        }
        if (fromDate != null && !fromDate.trim().isEmpty()) {
            sql.append("AND ThoiGian >= ? ");
            params.add(fromDate.trim() + " 00:00:00");
        }
        if (toDate != null && !toDate.trim().isEmpty()) {
            sql.append("AND ThoiGian <= ? ");
            params.add(toDate.trim() + " 23:59:59");
        }

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1);
                }
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "countSearchLogs error: " + e.getMessage(), e);
        }
        return 0;
    }

    public List<String> getDistinctTables() {
        List<String> list = new ArrayList<>();
        String sql = "SELECT DISTINCT BangTacDong FROM LOG_HE_THONG WHERE BangTacDong IS NOT NULL ORDER BY BangTacDong";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(rs.getString("BangTacDong"));
            }
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "getDistinctTables error: " + e.getMessage(), e);
        }
        return list;
    }

    public boolean deleteLog(int logId) {
        String sql = "DELETE FROM LOG_HE_THONG WHERE MaLog = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, logId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "deleteLog error: " + e.getMessage(), e);
            return false;
        }
    }

    public boolean clearAllLogs() {
        String sql = "DELETE FROM LOG_HE_THONG";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            LOGGER.log(Level.SEVERE, "clearAllLogs error: " + e.getMessage(), e);
            return false;
        }
    }
}
