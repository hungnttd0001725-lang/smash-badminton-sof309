package com.javaweb.connect;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.DriverManager;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Quản lý kết nối Database với HikariCP Connection Pool.
 * NFR-09: Connection pool để tái sử dụng kết nối, giảm overhead.
 * Hỗ trợ cấu hình qua biến môi trường hoặc System Properties.
 */
public class DBConnection {

    private static final Logger LOGGER = Logger.getLogger(DBConnection.class.getName());

    private static final String DEFAULT_URL = "jdbc:sqlserver://localhost:1433;"
            + "databaseName=BadmintonShopDB;"
            + "encrypt=true;"
            + "trustServerCertificate=true;"
            + "sendStringParametersAsUnicode=true;";
    private static final String DEFAULT_USER = "badminton_app";
    private static final String DEFAULT_PASS = "BadmintonShop@2026";

    private static volatile HikariDataSource dataSource;
    private static final Object LOCK = new Object();

    private static String[] resolveJdbcConfig() {
        String envUrl = System.getenv("DB_URL");
        String propUrl = System.getProperty("db.url");
        boolean hasCustomUrl = (envUrl != null && !envUrl.trim().isEmpty())
                || (propUrl != null && !propUrl.trim().isEmpty());
        String url = (envUrl != null && !envUrl.trim().isEmpty()) ? envUrl.trim()
                : (propUrl != null && !propUrl.trim().isEmpty()) ? propUrl.trim()
                        : DEFAULT_URL;

        String envUser = System.getenv("DB_USER");
        String propUser = System.getProperty("db.user");
        String user = (envUser != null && !envUser.trim().isEmpty()) ? envUser.trim()
                : (propUser != null && !propUser.trim().isEmpty()) ? propUser.trim()
                        : (hasCustomUrl ? null : DEFAULT_USER);

        String envPass = System.getenv("DB_PASSWORD");
        String propPass = System.getProperty("db.password");
        String pass = (envPass != null) ? envPass
                : (propPass != null) ? propPass
                        : (hasCustomUrl ? null : DEFAULT_PASS);

        return new String[]{url, user, pass};
    }

    /**
     * Khởi tạo HikariCP DataSource (lazy singleton, thread-safe).
     */
    private static HikariDataSource getDataSource() {
        if (dataSource == null || dataSource.isClosed()) {
            synchronized (LOCK) {
                if (dataSource == null || dataSource.isClosed()) {
                    try {
                        String[] cfg = resolveJdbcConfig();
                        String url = cfg[0];
                        String user = cfg[1];
                        String pass = cfg[2];

                        HikariConfig config = new HikariConfig();
                        config.setJdbcUrl(url);
                        if (user != null && !user.isEmpty()) {
                            config.setUsername(user);
                        }
                        if (pass != null && !pass.isEmpty()) {
                            config.setPassword(pass);
                        }
                        config.setDriverClassName("com.microsoft.sqlserver.jdbc.SQLServerDriver");

                        // Pool sizing: Cấu hình chuẩn HikariCP Invariants & Tối ưu đa luồng
                        config.setMinimumIdle(3);
                        config.setMaximumPoolSize(15);
                        try {
                            String poolEnv = System.getenv("DB_MAX_POOL_SIZE");
                            if (poolEnv != null && !poolEnv.trim().isEmpty()) {
                                config.setMaximumPoolSize(Integer.parseInt(poolEnv.trim()));
                            }
                        } catch (Exception ignored) {
                        }

                        config.setConnectionTimeout(10_000); // 10 giây (fail-fast, chống nghẽn luồng)
                        config.setIdleTimeout(300_000); // 5 phút
                        config.setMaxLifetime(1_800_000); // 30 phút
                        config.setLeakDetectionThreshold(60_000); // 60s phát hiện rò rỉ kết nối
                        config.setPoolName("BadmintonShop-HikariPool");

                        // Health check query cho SQL Server
                        config.setConnectionTestQuery("SELECT 1");
                        config.setValidationTimeout(3_000);

                        // Tối ưu hóa hiệu năng SQL Server: Bật bộ nhớ đệm Prepared Statement
                        // Server-Side
                        config.addDataSourceProperty("cachePrepStmts", "true");
                        config.addDataSourceProperty("prepStmtCacheSize", "500");
                        config.addDataSourceProperty("prepStmtCacheSqlLimit", "2048");
                        config.addDataSourceProperty("useServerPrepStmts", "true");

                        dataSource = new HikariDataSource(config);
                        LOGGER.info("HikariCP connection pool initialized successfully.");
                    } catch (Exception e) {
                        LOGGER.log(Level.SEVERE, "Failed to initialize HikariCP pool, fallback to DriverManager.", e);
                        // dataSource remains null → fallback to DriverManager below
                    }
                }
            }
        }
        return dataSource;
    }

    /**
     * Lấy kết nối từ pool (hoặc DriverManager nếu pool chưa khởi tạo được).
     * Không bao giờ trả về null - throw RuntimeException nếu không thể kết nối.
     * 
     * @return Connection object
     * @throws RuntimeException nếu không thể kết nối
     */
    public static Connection getConnection() {
        HikariDataSource ds = getDataSource();
        if (ds != null) {
            try {
                return ds.getConnection();
            } catch (Exception e) {
                LOGGER.log(Level.SEVERE,
                        "HikariCP pool failed to provide connection, attempting DriverManager fallback.", e);
            }
        }

        // Fallback to DriverManager nếu pool thất bại
        try {
            Class.forName("com.microsoft.sqlserver.jdbc.SQLServerDriver");
            String[] cfg = resolveJdbcConfig();
            String url = cfg[0];
            String user = cfg[1];
            String pass = cfg[2];

            if (user != null && pass != null) {
                return DriverManager.getConnection(url, user, pass);
            } else {
                return DriverManager.getConnection(url);
            }
        } catch (Exception e) {
            LOGGER.log(Level.SEVERE, "Cannot connect to database.", e);
            throw new RuntimeException("Cannot connect to database: " + e.getMessage(), e);
        }
    }

    /**
     * Đóng pool khi servlet context bị destroy (gọi từ ServletContextListener).
     */
    public static void closePool() {
        synchronized (LOCK) {
            if (dataSource != null) {
                if (!dataSource.isClosed()) {
                    dataSource.close();
                }
                dataSource = null;
                LOGGER.info("HikariCP connection pool closed.");
            }
        }
    }
}