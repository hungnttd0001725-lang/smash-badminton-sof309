package com.javaweb.test;

import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.dao.DichVuDanCuocDAO;
import com.javaweb.dao.NhaCungCapDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.NguoiDung;
import com.javaweb.model.NhaCungCap;
import com.javaweb.servlet.CustomerStringingServlet;
import com.javaweb.servlet.CustomerWarrantyServlet;
import jakarta.servlet.annotation.WebServlet;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định Cổng Dịch Vụ Khách Hàng (Đan Vợt, Bảo Hành Serial Laser) & Nâng Cấp Nhà Cung Cấp")
public class CustomerPortalsAndSupplierVerificationTest {

    @Test
    @DisplayName("TC-CUST-01: Kiểm định CustomerStringingServlet - Mapping, khởi tạo và lưu phiếu đan cước")
    public void testCustomerStringingServlet() {
        CustomerStringingServlet servlet = new CustomerStringingServlet();
        assertNotNull(servlet);

        WebServlet annotation = CustomerStringingServlet.class.getAnnotation(WebServlet.class);
        assertNotNull(annotation);
        assertTrue(java.util.Arrays.asList(annotation.urlPatterns()).contains("/stringing/booking"));

        DichVuDanCuocDAO dao = new DichVuDanCuocDAO();
        DichVuDanCuoc ticket = new DichVuDanCuoc(0, 10, "Nguyễn Tiến Đạt", "0914340309", "Vợt Test Yonex 100ZZ", "BG65 Titanium",
                new BigDecimal("11.5"), "4 Nút Yonex", "Chờ phân công", new BigDecimal("130000"), new BigDecimal("30000"));
        ticket.setGhiChu("Khách yêu cầu lấy trong ngày");
        ticket.setTrangThai(DichVuDanCuoc.STATUS_RECEIVED);
        boolean created = dao.createTicket(ticket);
        assertTrue(created, "Khách hàng phải tạo được phiếu đan cước trực tuyến");
        assertNotNull(dao.getTicketById(ticket.getMaPhieuDan()), "Phiếu đan cước phải truy vấn được");

        // Dọn dẹp bản ghi test
        dao.deleteTicket(ticket.getMaPhieuDan());
    }

    @Test
    @DisplayName("TC-CUST-02: Kiểm định CustomerWarrantyServlet - Mapping, tra cứu Laser Serial và gửi yêu cầu")
    public void testCustomerWarrantyServlet() {
        CustomerWarrantyServlet servlet = new CustomerWarrantyServlet();
        assertNotNull(servlet);

        WebServlet annotation = CustomerWarrantyServlet.class.getAnnotation(WebServlet.class);
        assertNotNull(annotation);
        assertTrue(java.util.Arrays.asList(annotation.urlPatterns()).contains("/warranty/claim"));

        BaoHanhSanPhamDAO dao = new BaoHanhSanPhamDAO();
        String testSerial = "TEST-LASER-SERIAL-2026";
        BaoHanhSanPham claim = new BaoHanhSanPham(0, testSerial, 1014, 10, 1, "Vợt Cầu Lông Test Serial", 12);
        claim.setTrangThai(BaoHanhSanPham.STATUS_PROCESSING);
        claim.setLyDoBaoHanh("[KH: Test User - SĐT: 0914340309] Nứt hướng 12h khi đập cầu");
        boolean created = dao.createWarranty(claim);
        assertTrue(created, "Phải lưu được phiếu bảo hành từ khách hàng");

        BaoHanhSanPham retrieved = dao.getWarrantyBySerial(testSerial);
        assertNotNull(retrieved, "Phải tra cứu được mã Serial Laser vừa tạo");
        assertEquals(BaoHanhSanPham.STATUS_PROCESSING, retrieved.getTrangThai());

        // Dọn dẹp bản ghi test để không lưu vết đơn hàng ảo #DH1014 vào CSDL thực tế
        dao.deleteWarranty(retrieved.getMaBaoHanh());
    }

    @Test
    @DisplayName("TC-CUST-03: Kiểm định NguoiDung.isAdmin() & getId() - Hỗ trợ phân quyền chặt chẽ")
    public void testNguoiDungAdminAndId() {
        NguoiDung admin1 = new NguoiDung();
        admin1.setMaNguoiDung(1);
        admin1.setVaiTro("Admin");
        assertTrue(admin1.isAdmin());
        assertEquals(1, admin1.getId());

        // admin2: email alone không đủ để là Admin - cần có vaiTro trong CSDL
        NguoiDung admin2 = new NguoiDung();
        admin2.setMaNguoiDung(2);
        admin2.setEmail("admin@badminton.com");
        admin2.setVaiTro("Admin"); // Phải có vaiTro hợp lệ từ DB
        assertTrue(admin2.isAdmin());

        // admin3: vaiTro phải là 'Admin' (tiếng Anh) - không dùng 'Quản trị viên'
        NguoiDung admin3 = new NguoiDung();
        admin3.setMaNguoiDung(3);
        admin3.setVaiTro("Admin");
        assertTrue(admin3.isAdmin());

        NguoiDung customer = new NguoiDung();
        customer.setMaNguoiDung(10);
        customer.setVaiTro("Khách hàng");
        customer.setEmail("customer@gmail.com");
        assertFalse(customer.isAdmin());
        assertEquals(10, customer.getId());

        NguoiDung datNguyen = new NguoiDung();
        datNguyen.setEmail("datnguyen632009@gmail.com");
        datNguyen.setVaiTro("Customer");
        assertFalse(datNguyen.isAdmin());
        assertTrue(datNguyen.isCustomer());

        // adminWithSpace: tên không đủ để là Admin - phải có vaiTro
        NguoiDung adminWithSpace = new NguoiDung();
        adminWithSpace.setHoTen("ADMIN ");
        adminWithSpace.setVaiTro("Admin"); // Phải có vaiTro hợp lệ
        assertTrue(adminWithSpace.isAdmin());
    }

    @Test
    @DisplayName("TC-CUST-04: Kiểm định NhaCungCap - CRUD bổ sung, isTrangThai() và delete")
    public void testNhaCungCapEnhancements() {
        NhaCungCapDAO dao = new NhaCungCapDAO();
        NhaCungCap ncc = new NhaCungCap(999, "NCC-TEST-UNIT", "Công Ty Thử Nghiệm", "Đại diện Test",
                "0988000111", "test@supplier.com", "Hà Nội", "0109999999", "Ghi chú hợp đồng");
        assertTrue(ncc.isTrangThai());
        assertEquals(1, ncc.getTrangThai());

        boolean created = dao.createSupplier(ncc);
        assertTrue(created);

        ncc.setNguoiLienHe("Đại diện cập nhật");
        boolean updated = dao.updateSupplier(ncc);
        assertTrue(updated);

        boolean deleted = dao.delete(ncc.getMaNCC());
        assertTrue(deleted, "Phải xóa được nhà cung cấp");
    }

    @Test
    @DisplayName("TC-CUST-05: Kiểm định CustomerCommandCenterServlet & các phương thức DAO Trung Tâm Chỉ Huy")
    public void testCustomerCommandCenterServlet() {
        com.javaweb.servlet.CustomerCommandCenterServlet servlet = new com.javaweb.servlet.CustomerCommandCenterServlet();
        assertNotNull(servlet);

        WebServlet annotation = com.javaweb.servlet.CustomerCommandCenterServlet.class.getAnnotation(WebServlet.class);
        assertNotNull(annotation);
        assertTrue(java.util.Arrays.asList(annotation.urlPatterns()).contains("/customer/command-center"));

        DichVuDanCuocDAO stringingDAO = new DichVuDanCuocDAO();
        java.util.List<DichVuDanCuoc> tickets = stringingDAO.getTicketsByUserIdOrPhone(10, "0987654321");
        assertNotNull(tickets, "Danh sách phiếu đan vợt truy vấn theo user/phone không được null");

        BaoHanhSanPhamDAO warrantyDAO = new BaoHanhSanPhamDAO();
        java.util.List<BaoHanhSanPham> warranties = warrantyDAO.getWarrantiesByUserId(10);
        assertNotNull(warranties, "Danh sách bảo hành truy vấn theo user không được null");
    }
}
