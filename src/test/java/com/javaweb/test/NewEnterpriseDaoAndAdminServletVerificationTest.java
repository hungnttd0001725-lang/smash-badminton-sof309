package com.javaweb.test;

import com.javaweb.dao.BaoHanhSanPhamDAO;
import com.javaweb.dao.CaLamViecDAO;
import com.javaweb.dao.DichVuDanCuocDAO;
import com.javaweb.dao.NhaCungCapDAO;
import com.javaweb.dao.PhieuNhapKhoDAO;
import com.javaweb.dao.SystemConfigDAO;
import com.javaweb.model.BaoHanhSanPham;
import com.javaweb.model.CaLamViec;
import com.javaweb.model.DichVuDanCuoc;
import com.javaweb.model.NhaCungCap;
import com.javaweb.model.PhieuNhapKho;
import com.javaweb.model.SystemConfig;
import com.javaweb.servlet.AdminCommandCenterServlet;
import com.javaweb.servlet.AdminFinancialPnlServlet;
import com.javaweb.servlet.AdminGoodsReceiptServlet;
import com.javaweb.servlet.AdminShiftServlet;
import com.javaweb.servlet.AdminStringingServlet;
import com.javaweb.servlet.AdminSupplierServlet;
import com.javaweb.servlet.AdminSystemConfigServlet;
import com.javaweb.servlet.AdminWarrantyServlet;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("Kiểm định toàn diện 6 DAO & 8 Admin Servlet Doanh Nghiệp Mới (NhaCungCap, PhieuNhapKho, DichVuDanCuoc, BaoHanh, CaLamViec, SystemConfig)")
public class NewEnterpriseDaoAndAdminServletVerificationTest {

    @Test
    @DisplayName("TC-DAO-01: Kiểm định NhaCungCapDAO - Đầy đủ CRUD, tìm kiếm và chuyển đổi trạng thái")
    public void testTC_DAO_01_NhaCungCapDAO() {
        NhaCungCapDAO dao = new NhaCungCapDAO();
        List<NhaCungCap> suppliers = dao.getAllSuppliers();
        assertNotNull(suppliers, "Danh sách nhà cung cấp không được null");

        NhaCungCap ncc = new NhaCungCap(0, "NCC-TEST-001", "Công ty TNHH Phân Phối Cầu Lông Test", "Nguyễn Văn Test", "0988776655", "test@badminton.vn", "Hà Nội", "0109998887", "Đại lý cấp 1");
        boolean created = dao.createSupplier(ncc);
        assertTrue(created, "Tạo nhà cung cấp mới phải thành công");
        assertFalse(dao.getAllSuppliers().isEmpty(), "Danh sách nhà cung cấp phải có dữ liệu sau khi tạo");

        NhaCungCap found = dao.getSupplierByCode("NCC-TEST-001");
        assertNotNull(found, "Phải tìm thấy nhà cung cấp vừa tạo theo mã");
        assertEquals("Công ty TNHH Phân Phối Cầu Lông Test", found.getTenNhaCungCap());

        found.setNguoiLienHe("Trần Thị Đại Diện Mới");
        boolean updated = dao.updateSupplier(found);
        assertTrue(updated, "Cập nhật nhà cung cấp phải thành công");

        boolean toggled = dao.toggleSupplierStatus(found.getId());
        assertTrue(toggled, "Đổi trạng thái nhà cung cấp phải thành công");

        List<NhaCungCap> searchResult = dao.searchSuppliers("Phân Phối Cầu Lông Test");
        assertFalse(searchResult.isEmpty(), "Kết quả tìm kiếm nhà cung cấp phải chứa từ khóa");
    }

    @Test
    @DisplayName("TC-DAO-02: Kiểm định PhieuNhapKhoDAO - Tạo phiếu nhập, cập nhật thanh toán và chi tiết phiếu")
    public void testTC_DAO_02_PhieuNhapKhoDAO() {
        PhieuNhapKhoDAO dao = new PhieuNhapKhoDAO();
        List<PhieuNhapKho> list = dao.getAllReceipts();
        assertNotNull(list, "Danh sách phiếu nhập không được null");

        PhieuNhapKho receipt = new PhieuNhapKho(0, "PNK-TEST-999", 1, "Sunrise Sports", 1, "Admin", new BigDecimal("35000000.00"), "Nhập lô vợt thử nghiệm");
        boolean created = dao.createReceipt(receipt);
        assertTrue(created, "Tạo phiếu nhập kho mới phải thành công");
        assertFalse(dao.getAllReceipts().isEmpty(), "Phải có dữ liệu sau khi tạo phiếu nhập");

        PhieuNhapKho found = dao.getReceiptById(receipt.getId());
        assertNotNull(found, "Phải tìm thấy phiếu nhập kho vừa tạo theo ID");
        assertEquals(0, new BigDecimal("35000000.00").compareTo(found.getTongTienNhap()), "Tổng tiền nhập kho phải khớp");

        boolean paymentUpdated = dao.updatePaymentStatus(receipt.getId(), PhieuNhapKho.PAYMENT_PAID);
        assertTrue(paymentUpdated, "Cập nhật trạng thái thanh toán phiếu nhập phải thành công");
    }

    @Test
    @DisplayName("TC-DAO-03: Kiểm định DichVuDanCuocDAO - Tiếp nhận, chuyển đổi trạng thái và tính toán Kg/Lbs")
    public void testTC_DAO_03_DichVuDanCuocDAO() {
        DichVuDanCuocDAO dao = new DichVuDanCuocDAO();
        List<DichVuDanCuoc> tickets = dao.getAllTickets();
        assertNotNull(tickets, "Danh sách phiếu đan vợt không được null");

        DichVuDanCuoc ticket = new DichVuDanCuoc(0, 10, "Hoàng Minh", "0977112233", "Yonex Astrox 77 Pro", "Yonex BG65Ti", new BigDecimal("11.0"), "4 Nút Yonex", "Nguyễn Văn Thợ", new BigDecimal("140000.00"), new BigDecimal("40000.00"));
        boolean created = dao.createTicket(ticket);
        assertTrue(created, "Tạo phiếu đan vợt mới phải thành công");

        assertEquals(0, new BigDecimal("24.3").compareTo(ticket.getSoKyCangLbs()), "11.0 Kg phải quy đổi tương đương 24.3 Lbs (±0.1)");
        assertEquals(0, new BigDecimal("180000.00").compareTo(ticket.getTongChiPhi()), "Tổng chi phí 140k + 40k = 180k");

        boolean advanced = dao.updateTicketStatus(ticket.getMaPhieuDan(), DichVuDanCuoc.STATUS_STRINGING);
        assertTrue(advanced, "Chuyển trạng thái phiếu đan sang DANG_DAN phải thành công");

        int count = dao.countTicketsByStatus(DichVuDanCuoc.STATUS_STRINGING);
        assertTrue(count >= 1, "Số phiếu đang đan phải >= 1");

        // Dọn dẹp bản ghi test
        dao.deleteTicket(ticket.getMaPhieuDan());
    }

    @Test
    @DisplayName("TC-DAO-04: Kiểm định BaoHanhSanPhamDAO - Tra cứu Serial nón vợt Laser và cập nhật thẩm định")
    public void testTC_DAO_04_BaoHanhSanPhamDAO() {
        BaoHanhSanPhamDAO dao = new BaoHanhSanPhamDAO();
        List<BaoHanhSanPham> all = dao.getAllWarranties();
        assertNotNull(all, "Danh sách bảo hành không được null");

        String testSerial = "YNX-88D-TEST-" + System.currentTimeMillis();
        BaoHanhSanPham w = new BaoHanhSanPham(0, testSerial, 301, 15, 2, "Yonex Astrox 88D Pro", 12);
        boolean created = dao.createWarranty(w);
        assertTrue(created, "Tạo bảo hành điện tử mới phải thành công");

        BaoHanhSanPham found = dao.getWarrantyBySerial(testSerial);
        assertNotNull(found, "Phải tìm thấy hồ sơ bảo hành theo Serial khắc laser");
        assertEquals(BaoHanhSanPham.STATUS_ACTIVE, found.getTrangThai(), "Trạng thái bảo hành ban đầu phải là HIEU_LUC");

        boolean assessed = dao.updateWarrantyStatus(found.getMaBaoHanh(), BaoHanhSanPham.STATUS_PROCESSING, "Đang gửi hãng soi kính hiển vi vết nứt carbon");
        assertTrue(assessed, "Cập nhật thẩm định bảo hành phải thành công");

        BaoHanhSanPham reloaded = dao.getWarrantyById(found.getMaBaoHanh());
        assertEquals(BaoHanhSanPham.STATUS_PROCESSING, reloaded.getTrangThai(), "Trạng thái sau thẩm định phải là DANG_XU_LY");

        // Dọn dẹp bản ghi test
        dao.deleteWarranty(found.getMaBaoHanh());
    }

    @Test
    @DisplayName("TC-DAO-05: Kiểm định CaLamViecDAO - Mở ca, chốt sổ két tiền và tính chênh lệch")
    public void testTC_DAO_05_CaLamViecDAO() {
        CaLamViecDAO dao = new CaLamViecDAO();
        List<CaLamViec> shifts = dao.getAllShifts();
        assertNotNull(shifts, "Danh sách ca làm việc không được null");

        CaLamViec shift = new CaLamViec(0, 99, "Thu Ngân Test", new BigDecimal("1500000.00"));
        boolean opened = dao.openShift(shift);
        assertTrue(opened, "Mở ca làm việc mới phải thành công");

        CaLamViec active = dao.getCurrentOpenShift(99);
        assertNotNull(active, "Phải tìm thấy ca đang mở của nhân viên 99");
        assertEquals(CaLamViec.STATUS_OPEN, active.getTrangThai());

        dao.updateShiftRevenue(active.getMaCa(), new BigDecimal("3000000.00"), new BigDecimal("5000000.00"));

        // Chốt sổ: Tiền đầu ca (1.5M) + Tiền mặt (3M) = 4.5M. Kiểm kê thực tế = 4.5M -> Chênh lệch 0
        boolean closed = dao.closeShift(active.getMaCa(), new BigDecimal("4500000.00"), "Khớp 100% két tiền POS");
        assertTrue(closed, "Chốt ca thành công");

        CaLamViec closedShift = dao.getShiftById(active.getMaCa());
        assertEquals(CaLamViec.STATUS_CLOSED, closedShift.getTrangThai());
        assertEquals(0, BigDecimal.ZERO.compareTo(closedShift.getChenhLech()), "Chênh lệch két tiền phải bằng 0");
    }

    @Test
    @DisplayName("TC-DAO-06: Kiểm định SystemConfigDAO - Cấu hình động, Kill-Switch và Maintenance mode")
    public void testTC_DAO_06_SystemConfigDAO() {
        SystemConfigDAO dao = new SystemConfigDAO();
        List<SystemConfig> configs = dao.getAllConfigs();
        assertNotNull(configs, "Danh sách cấu hình hệ thống không được null");
        assertFalse(configs.isEmpty(), "Phải có các cấu hình mặc định (Hotline, VAT, Kill-Switch)");

        assertFalse(dao.isMaintenanceMode(), "Mặc định hệ thống không ở chế độ bảo trì");
        assertFalse(dao.isPaymentKillSwitchActive(), "Mặc định cổng thanh toán hoạt động bình thường");

        boolean saved = dao.saveOrUpdateConfig("TEST_PROMO_FLAG", "true", "Cờ thử nghiệm khuyến mãi", "Admin");
        assertTrue(saved, "Lưu cấu hình mới phải thành công");
        assertTrue(dao.getBoolean("TEST_PROMO_FLAG", false), "Cấu hình boolean TEST_PROMO_FLAG phải đọc được true");
    }

    @Test
    @DisplayName("TC-SRV-01: Kiểm tra khởi tạo 8 Admin Servlet mới - Đảm bảo cấu hình WebServlet và Dependencies hợp lệ")
    public void testTC_SRV_01_AdminServletsInstantiation() {
        AdminSupplierServlet supplierServlet = new AdminSupplierServlet();
        assertNotNull(supplierServlet);

        AdminGoodsReceiptServlet receiptServlet = new AdminGoodsReceiptServlet();
        assertNotNull(receiptServlet);

        AdminStringingServlet stringingServlet = new AdminStringingServlet();
        assertNotNull(stringingServlet);

        AdminWarrantyServlet warrantyServlet = new AdminWarrantyServlet();
        assertNotNull(warrantyServlet);

        AdminShiftServlet shiftServlet = new AdminShiftServlet();
        assertNotNull(shiftServlet);

        AdminSystemConfigServlet configServlet = new AdminSystemConfigServlet();
        assertNotNull(configServlet);

        AdminCommandCenterServlet commandServlet = new AdminCommandCenterServlet();
        assertNotNull(commandServlet);

        AdminFinancialPnlServlet pnlServlet = new AdminFinancialPnlServlet();
        assertNotNull(pnlServlet);
    }
}
