package com.javaweb.dao;

import com.javaweb.connect.DBConnection;
import com.javaweb.model.SystemConfig;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Data Access Object cho Cấu Hình Hệ Thống & Kill-Switch Khẩn Cấp (SYSTEM_CONFIG)
 * Master FRS Phần XVI: FR-ADM-19 -> FR-ADM-30
 */
public class SystemConfigDAO {
    private static final Logger LOGGER = Logger.getLogger(SystemConfigDAO.class.getName());
    private static final Object SCHEMA_LOCK = new Object();
    private static volatile boolean schemaInitialized = false;

    public SystemConfigDAO() {
        ensureTableExists();
    }

    private static void ensureTableExists() {
        if (schemaInitialized) return;
        synchronized (SCHEMA_LOCK) {
            if (schemaInitialized) return;
            String sql = "IF OBJECT_ID('SYSTEM_CONFIG', 'U') IS NULL " +
                         "CREATE TABLE SYSTEM_CONFIG (" +
                         "    ConfigKey VARCHAR(100) PRIMARY KEY," +
                         "    ConfigValue NVARCHAR(1000) NOT NULL," +
                         "    Description NVARCHAR(500) NULL," +
                         "    LastUpdated DATETIME DEFAULT GETDATE()," +
                         "    UpdatedBy NVARCHAR(100) NULL" +
                         "); " +
                         "IF NOT EXISTS (SELECT 1 FROM SYSTEM_CONFIG) " +
                         "BEGIN " +
                         "    INSERT INTO SYSTEM_CONFIG (ConfigKey, ConfigValue, Description, UpdatedBy) VALUES " +
                         "    ('STORE_HOTLINE', '0914340309', N'Hotline CSKH', N'System'), " +
                         "    ('STORE_VAT_PERCENT', '8', N'Thuế suất VAT (%)', N'System'), " +
                         "    ('PAYMENT_KILL_SWITCH', 'false', N'Kill-Switch cổng thanh toán', N'System'), " +
                         "    ('SYSTEM_MAINTENANCE_MODE', 'false', N'Chế độ bảo trì hệ thống', N'System'), " +
                         "    ('FREESHIP_MIN_ORDER_VND', '500000', N'Ngưỡng miễn phí vận chuyển', N'System'), " +
                         "    ('ORDER_AUTO_CANCEL_TTL_MINUTES', '1440', N'Thời gian tự động hủy đơn chưa thanh toán', N'System'); " +
                         "END";
            try (Connection conn = DBConnection.getConnection()) {
                if (conn != null) {
                    try (Statement stmt = conn.createStatement()) {
                        stmt.execute(sql);
                        schemaInitialized = true;
                    }
                }
            } catch (Exception e) {
                LOGGER.log(Level.SEVERE, "Không thể kết nối DB để khởi tạo bảng SYSTEM_CONFIG", e);
            }
        }
    }

    public List<SystemConfig> getAllConfigs() {
        List<SystemConfig> list = queryAllConfigs();
        if (list.isEmpty()) {
            seedDefaultConfigs();
            list = queryAllConfigs();
        }
        return list;
    }

    public void seedDefaultConfigs() {
        saveOrUpdateConfig(SystemConfig.KEY_HOTLINE, "0914340309", "Hotline CSKH", "System");
        saveOrUpdateConfig(SystemConfig.KEY_VAT_PERCENT, "8", "Thuế suất VAT (%)", "System");
        saveOrUpdateConfig(SystemConfig.KEY_PAYMENT_KILL_SWITCH, "false", "Kill-Switch cổng thanh toán", "System");
        saveOrUpdateConfig(SystemConfig.KEY_MAINTENANCE_MODE, "false", "Chế độ bảo trì hệ thống", "System");
        saveOrUpdateConfig(SystemConfig.KEY_FREESHIP_THRESHOLD, "500000", "Ngưỡng miễn phí vận chuyển", "System");
        saveOrUpdateConfig(SystemConfig.KEY_ORDER_AUTO_CANCEL_MINUTES, "1440", "Thời gian tự động hủy đơn", "System");
    }

    private List<SystemConfig> queryAllConfigs() {
        List<SystemConfig> list = new ArrayList<>();
        String sql = "SELECT * FROM SYSTEM_CONFIG ORDER BY ConfigKey ASC";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql);
                     ResultSet rs = ps.executeQuery()) {
                    while (rs.next()) {
                        list.add(mapResultSet(rs));
                    }
                    return list;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi truy vấn SQL SYSTEM_CONFIG", e);
        }
        return list;
    }

    public SystemConfig getConfigByKey(String key) {
        if (key == null) return null;
        String sql = "SELECT * FROM SYSTEM_CONFIG WHERE ConfigKey = ?";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement ps = conn.prepareStatement(sql)) {
                    ps.setString(1, key);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            return mapResultSet(rs);
                        }
                    }
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi truy vấn config theo key trong SQL", e);
        }
        return null;
    }

    public String getValue(String key, String defaultValue) {
        SystemConfig cfg = getConfigByKey(key);
        return (cfg != null && cfg.getConfigValue() != null) ? cfg.getConfigValue() : defaultValue;
    }

    public boolean getBoolean(String key, boolean defaultValue) {
        SystemConfig cfg = getConfigByKey(key);
        return cfg != null ? cfg.getBooleanValue() : defaultValue;
    }

    public boolean saveOrUpdateConfig(String key, String value, String description, String updatedBy) {
        if (key == null || value == null) return false;
        String sqlUpdate = "UPDATE SYSTEM_CONFIG SET ConfigValue = ?, Description = ?, LastUpdated = GETDATE(), UpdatedBy = ? WHERE ConfigKey = ?";
        String sqlInsert = "INSERT INTO SYSTEM_CONFIG (ConfigKey, ConfigValue, Description, LastUpdated, UpdatedBy) VALUES (?, ?, ?, GETDATE(), ?)";
        try (Connection conn = DBConnection.getConnection()) {
            if (conn != null) {
                try (PreparedStatement psUpdate = conn.prepareStatement(sqlUpdate)) {
                    psUpdate.setString(1, value);
                    psUpdate.setString(2, description);
                    psUpdate.setString(3, updatedBy);
                    psUpdate.setString(4, key);
                    int affected = psUpdate.executeUpdate();
                    if (affected > 0) {
                        return true;
                    }
                }
                try (PreparedStatement psInsert = conn.prepareStatement(sqlInsert)) {
                    psInsert.setString(1, key);
                    psInsert.setString(2, value);
                    psInsert.setString(3, description);
                    psInsert.setString(4, updatedBy);
                    return psInsert.executeUpdate() > 0;
                }
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Lỗi lưu cấu hình vào SQL SYSTEM_CONFIG", e);
        }
        return false;
    }

    public boolean isMaintenanceMode() {
        return getBoolean(SystemConfig.KEY_MAINTENANCE_MODE, false);
    }

    public boolean isPaymentKillSwitchActive() {
        return getBoolean(SystemConfig.KEY_PAYMENT_KILL_SWITCH, false);
    }

    private static SystemConfig mapResultSet(ResultSet rs) throws SQLException {
        SystemConfig c = new SystemConfig();
        c.setConfigKey(rs.getString("ConfigKey"));
        c.setConfigValue(rs.getString("ConfigValue"));
        c.setDescription(rs.getString("Description"));
        c.setLastUpdated(rs.getTimestamp("LastUpdated"));
        c.setUpdatedBy(rs.getString("UpdatedBy"));
        return c;
    }
}
