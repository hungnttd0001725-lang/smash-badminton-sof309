package com.javaweb.connect;

import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.util.logging.Logger;

/**
 * ServletContextListener để:
 * 1. Khởi tạo DB schema khi app startup.
 * 2. Đóng HikariCP connection pool sạch khi app shutdown.
 * Giúp tránh resource leak khi Tomcat undeploy/reload.
 */
@WebListener
public class DBConnectionPoolListener implements ServletContextListener {

    private static final Logger LOGGER = Logger.getLogger(DBConnectionPoolListener.class.getName());

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        LOGGER.info("BadmintonShop: Application starting up...");
        try {
            UpdateDBSchema.main(new String[]{});
            LOGGER.info("BadmintonShop: DB schema verified/updated.");
        } catch (Exception e) {
            LOGGER.warning("BadmintonShop: DB schema update warning: " + e.getMessage());
        }
        // Warm up connection pool
        try (var conn = DBConnection.getConnection()) {
            LOGGER.info("BadmintonShop: HikariCP pool warmed up, connection OK.");
        } catch (Exception e) {
            LOGGER.warning("BadmintonShop: Connection pool warm-up failed: " + e.getMessage());
        }

        // Sync physical images with database (remove missing image records, link existing images)
        try {
            String webappRoot = sce.getServletContext().getRealPath("");
            com.javaweb.service.ProductImageSyncService.syncPhysicalImagesWithDatabase(webappRoot);
            LOGGER.info("BadmintonShop: Product physical images synced with database.");
        } catch (Exception e) {
            LOGGER.warning("BadmintonShop: Product image sync warning: " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        LOGGER.info("BadmintonShop: Application shutting down, closing connection pool...");
        DBConnection.closePool();
    }
}
