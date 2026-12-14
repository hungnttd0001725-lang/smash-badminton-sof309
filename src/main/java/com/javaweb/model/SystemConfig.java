package com.javaweb.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 * Model đại diện cho Cấu Hình Động Hệ Thống & Cờ Khẩn Cấp (System Dynamic Config & Emergency Flags)
 * Master FRS Phần XVI: FR-ADM-19 -> FR-ADM-30
 */
public class SystemConfig implements Serializable {
    private static final long serialVersionUID = 1L;

    public static final String KEY_MAINTENANCE_MODE = "SYSTEM_MAINTENANCE_MODE";
    public static final String KEY_PAYMENT_KILL_SWITCH = "PAYMENT_KILL_SWITCH";
    public static final String KEY_FREESHIP_THRESHOLD = "FREESHIP_MIN_ORDER_VND";
    public static final String KEY_ORDER_AUTO_CANCEL_MINUTES = "ORDER_AUTO_CANCEL_TTL_MINUTES";
    public static final String KEY_HOTLINE = "STORE_HOTLINE";
    public static final String KEY_VAT_PERCENT = "STORE_VAT_PERCENT";

    private String configKey;
    private String configValue;
    private String description;
    private Timestamp lastUpdated;
    private String updatedBy;

    public SystemConfig() {
        this.lastUpdated = new Timestamp(System.currentTimeMillis());
    }

    public SystemConfig(String configKey, String configValue, String description, String updatedBy) {
        this.configKey = configKey;
        this.configValue = configValue;
        this.description = description;
        this.lastUpdated = new Timestamp(System.currentTimeMillis());
        this.updatedBy = updatedBy;
    }

    public boolean getBooleanValue() {
        return "true".equalsIgnoreCase(this.configValue) || "1".equals(this.configValue);
    }

    public long getLongValue(long defaultValue) {
        try {
            return Long.parseLong(this.configValue);
        } catch (Exception e) {
            return defaultValue;
        }
    }

    public double getDoubleValue(double defaultValue) {
        try {
            return Double.parseDouble(this.configValue);
        } catch (Exception e) {
            return defaultValue;
        }
    }

    public String getConfigKey() {
        return configKey;
    }

    public void setConfigKey(String configKey) {
        this.configKey = configKey;
    }

    public String getConfigValue() {
        return configValue;
    }

    public void setConfigValue(String configValue) {
        this.configValue = configValue;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public Timestamp getLastUpdated() {
        return lastUpdated;
    }

    public void setLastUpdated(Timestamp lastUpdated) {
        this.lastUpdated = lastUpdated;
    }

    public String getUpdatedBy() {
        return updatedBy;
    }

    public void setUpdatedBy(String updatedBy) {
        this.updatedBy = updatedBy;
    }

    @Override
    public String toString() {
        return "SystemConfig{" +
                "configKey='" + configKey + '\'' +
                ", configValue='" + configValue + '\'' +
                ", updatedBy='" + updatedBy + '\'' +
                '}';
    }
}
