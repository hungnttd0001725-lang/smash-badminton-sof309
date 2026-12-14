package com.javaweb.test;

import com.javaweb.connect.DBConnection;
import com.javaweb.constant.OrderStatus;
import com.javaweb.constant.PaymentStatus;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.sql.Connection;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Kiểm định toàn diện HikariCP Connection Pool, OrderStatus State Machine,
 * và tính toàn vẹn CSDL.
 */
public class ConnectionPoolAndSchemaIntegrityTest {

    @Test
    @DisplayName("POOL-01: Kiểm tra kết nối từ HikariCP Pool")
    public void testHikariCPConnectionAcquisition() {
        assertDoesNotThrow(() -> {
            try (Connection conn = DBConnection.getConnection()) {
                assertNotNull(conn, "Connection từ HikariCP DataSource không được null");
                assertFalse(conn.isClosed(), "Connection phải còn mở khi lấy ra từ pool");
            }
        });
    }

    @Test
    @DisplayName("STATE-02: Kiểm định State Machine OrderStatus")
    public void testOrderStatusTransitions() {
        // Hợp lệ từ Chờ xác nhận
        assertTrue(OrderStatus.canTransition("Chờ xác nhận", "Đang xử lý"));
        assertTrue(OrderStatus.canTransition("Chờ xác nhận", "Đã hủy"));
        assertFalse(OrderStatus.canTransition("Chờ xác nhận", "Hoàn thành"));

        // Hợp lệ từ Đang xử lý
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Đang giao hàng"));
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Hoàn thành"));
        assertTrue(OrderStatus.canTransition("Đang xử lý", "Đã hủy"));

        // Hợp lệ từ Đang giao hàng
        assertTrue(OrderStatus.canTransition("Đang giao hàng", "Hoàn thành"));
        assertTrue(OrderStatus.canTransition("Đang giao hàng", "Đã hủy"));
        assertFalse(OrderStatus.canTransition("Đang giao hàng", "Đang xử lý"));

        // Không thể đổi khi đã Hoàn thành hoặc Đã hủy
        assertFalse(OrderStatus.canTransition("Hoàn thành", "Đang xử lý"));
        assertFalse(OrderStatus.canTransition("Hoàn thành", "Đã hủy"));
        assertFalse(OrderStatus.canTransition("Đã hủy", "Đang xử lý"));
        assertFalse(OrderStatus.canTransition("Đã hủy", "Hoàn thành"));

        // Trạng thái giữ nguyên luôn hợp lệ
        assertTrue(OrderStatus.canTransition("Hoàn thành", "Hoàn thành"));
        assertTrue(OrderStatus.canTransition("Đã hủy", "Đã hủy"));
    }

    @Test
    @DisplayName("STATUS-03: Kiểm định chuẩn hóa OrderStatus từ các biến thể chuỗi")
    public void testOrderStatusFromStringVariants() {
        assertEquals(OrderStatus.PENDING, OrderStatus.fromString("Pending"));
        assertEquals(OrderStatus.PENDING, OrderStatus.fromString("Cho xac nhan"));
        assertEquals(OrderStatus.PENDING, OrderStatus.fromString("Chờ xác nhận"));

        assertEquals(OrderStatus.PROCESSING, OrderStatus.fromString("Processing"));
        assertEquals(OrderStatus.PROCESSING, OrderStatus.fromString("Dang xu ly"));
        assertEquals(OrderStatus.PROCESSING, OrderStatus.fromString("Đang xử lý"));

        assertEquals(OrderStatus.SHIPPING, OrderStatus.fromString("Shipping"));
        assertEquals(OrderStatus.SHIPPING, OrderStatus.fromString("Dang giao hàng"));
        assertEquals(OrderStatus.SHIPPING, OrderStatus.fromString("Đang giao hàng"));

        assertEquals(OrderStatus.COMPLETED, OrderStatus.fromString("Completed"));
        assertEquals(OrderStatus.COMPLETED, OrderStatus.fromString("Hoan thanh"));
        assertEquals(OrderStatus.COMPLETED, OrderStatus.fromString("Hoàn thành"));

        assertEquals(OrderStatus.CANCELLED, OrderStatus.fromString("Cancelled"));
        assertEquals(OrderStatus.CANCELLED, OrderStatus.fromString("Da huy"));
        assertEquals(OrderStatus.CANCELLED, OrderStatus.fromString("Đã hủy"));
    }

    @Test
    @DisplayName("PAYMENT-04: Kiểm định PaymentStatus chuẩn hóa tiếng Việt")
    public void testPaymentStatusCanonicalValues() {
        assertEquals("Chờ xác nhận", PaymentStatus.PENDING_CONFIRMATION.getValue());
        assertEquals("Đã thanh toán", PaymentStatus.PAID.getValue());
        assertEquals("Từ chối", PaymentStatus.REJECTED.getValue());
        assertEquals("Chưa thanh toán", PaymentStatus.UNPAID.getValue());

        assertTrue(PaymentStatus.isPending("Chờ xác nhận"));
        assertTrue(PaymentStatus.isPending("Cho xac nhan"));
        assertTrue(PaymentStatus.isPending("Pending"));

        assertTrue(PaymentStatus.isPaid("Đã thanh toán"));
        assertTrue(PaymentStatus.isPaid("Da thanh toan"));
        assertTrue(PaymentStatus.isPaid("Paid"));
    }
}
