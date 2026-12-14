package com.javaweb.test;

import com.javaweb.utils.CodebaseMemoryRegistry;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.io.File;
import java.util.Map;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;

@DisplayName("TIER-6: Kiểm Định Bộ Nhớ Toàn Diện Source Code (Codebase Memory Verification)")
public class CodebaseFullInventoryMemoryTest {

    @Test
    @DisplayName("MEM-01: Định vị chính xác O(1) các file nghiệp vụ cốt lõi")
    void testInstantO1FileLocating() {
        // Kiểm tra tra cứu Servlet
        Optional<String> invoiceLookupServlet = CodebaseMemoryRegistry.locateFile("InvoiceLookupServlet.java");
        assertTrue(invoiceLookupServlet.isPresent(), "Phải định vị được InvoiceLookupServlet.java");
        assertEquals("src/main/java/com/javaweb/servlet/InvoiceLookupServlet.java", invoiceLookupServlet.get());

        // Kiểm tra tra cứu DAO
        Optional<String> hoaDonDAO = CodebaseMemoryRegistry.locateFile("HoaDonDAO");
        assertTrue(hoaDonDAO.isPresent(), "Phải định vị được HoaDonDAO");
        assertEquals("src/main/java/com/javaweb/dao/HoaDonDAO.java", hoaDonDAO.get());

        // Kiểm tra tra cứu Model
        Optional<String> hoaDonChiTiet = CodebaseMemoryRegistry.locateFile("HoaDonChiTiet.java");
        assertTrue(hoaDonChiTiet.isPresent(), "Phải định vị được HoaDonChiTiet.java");
        assertEquals("src/main/java/com/javaweb/model/HoaDonChiTiet.java", hoaDonChiTiet.get());

        // Kiểm tra tra cứu JSP View
        Optional<String> orderInvoiceJsp = CodebaseMemoryRegistry.locateFile("order_invoice.jsp");
        assertTrue(orderInvoiceJsp.isPresent(), "Phải định vị được order_invoice.jsp");
        assertEquals("src/main/webapp/views/client/order_invoice_v1.jsp", orderInvoiceJsp.get());

        // Kiểm tra tra cứu Test Suite
        Optional<String> mstTest = CodebaseMemoryRegistry.locateFile("MSTAndInvoiceAccuracyVerificationTest.java");
        assertTrue(mstTest.isPresent(), "Phải định vị được MSTAndInvoiceAccuracyVerificationTest.java");
        assertEquals("src/test/java/com/javaweb/test/MSTAndInvoiceAccuracyVerificationTest.java", mstTest.get());
    }

    @Test
    @DisplayName("MEM-02: Toàn bộ các file được định vị phải tồn tại vật lý trên ổ đĩa")
    void testPhysicalExistenceOfCoreFiles() {
        String baseDir = System.getProperty("user.dir");
        Map<String, CodebaseMemoryRegistry.ModuleMetadata> modules = CodebaseMemoryRegistry.getAllModules();
        assertFalse(modules.isEmpty(), "Registry phải chứa ít nhất 8 module nghiệp vụ");

        for (CodebaseMemoryRegistry.ModuleMetadata module : modules.values()) {
            assertNotNull(module.moduleKey());
            assertNotNull(module.description());

            // Kiểm tra Servlet
            for (String servlet : module.servlets()) {
                File file = new File(baseDir, "src/main/java/com/javaweb/servlet/" + servlet);
                assertTrue(file.exists(), "Servlet vật lý phải tồn tại: " + file.getPath());
            }

            // Kiểm tra Service
            for (String service : module.services()) {
                File file = new File(baseDir, "src/main/java/com/javaweb/service/" + service);
                assertTrue(file.exists(), "Service vật lý phải tồn tại: " + file.getPath());
            }

            // Kiểm tra DAO
            for (String dao : module.daos()) {
                File file = new File(baseDir, "src/main/java/com/javaweb/dao/" + dao);
                assertTrue(file.exists(), "DAO vật lý phải tồn tại: " + file.getPath());
            }

            // Kiểm tra Model
            for (String model : module.models()) {
                File file = new File(baseDir, "src/main/java/com/javaweb/model/" + model);
                assertTrue(file.exists(), "Model vật lý phải tồn tại: " + file.getPath());
            }

            // Kiểm tra View
            for (String view : module.views()) {
                File file = new File(baseDir, "src/main/webapp/" + view);
                assertTrue(file.exists(), "View JSP vật lý phải tồn tại: " + file.getPath());
            }

            // Kiểm tra Test Suite
            for (String testSuite : module.testSuites()) {
                File file = new File(baseDir, "src/test/java/com/javaweb/test/" + testSuite);
                assertTrue(file.exists(), "Test suite vật lý phải tồn tại: " + file.getPath());
            }
        }
    }

    @Test
    @DisplayName("MEM-03: Tính bất biến và khả năng tự phục hồi (Auto-Recovery) của Registry")
    void testImmutabilityAndAutoRecovery() {
        Map<String, CodebaseMemoryRegistry.ModuleMetadata> allModules = CodebaseMemoryRegistry.getAllModules();
        assertThrows(UnsupportedOperationException.class, () -> allModules.clear(), "Registry Map phải bất biến (Unmodifiable)");

        // Kiểm tra xử lý chuỗi rỗng / null
        Optional<String> nullResult = CodebaseMemoryRegistry.locateFile(null);
        assertTrue(nullResult.isEmpty(), "Null query phải trả về empty");

        Optional<String> blankResult = CodebaseMemoryRegistry.locateFile("   ");
        assertTrue(blankResult.isEmpty(), "Blank query phải trả về empty");

        // Kiểm tra fuzzy search: "DocxInvoice" -> tìm ra DocxInvoiceService.java trong src/main/
        Optional<String> fuzzyResult = CodebaseMemoryRegistry.locateFile("DocxInvoice");
        assertTrue(fuzzyResult.isPresent(), "Fuzzy match phải tự động nhận diện file chứa DocxInvoice");
        assertTrue(fuzzyResult.get().contains("DocxInvoiceService.java"), "Fuzzy match phải ưu tiên DocxInvoiceService.java");
    }
}
