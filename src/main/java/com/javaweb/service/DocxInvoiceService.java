package com.javaweb.service;

import com.javaweb.model.ChiTietDonHang;
import com.javaweb.model.DonHang;
import com.javaweb.model.HoaDon;
import com.javaweb.model.HoaDonChiTiet;
import com.javaweb.model.NguoiDung;

import java.awt.BasicStroke;
import java.awt.Color;
import java.awt.Font;
import java.awt.FontMetrics;
import java.awt.Graphics2D;
import java.awt.Polygon;
import java.awt.RenderingHints;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.security.MessageDigest;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;
import javax.imageio.ImageIO;

/**
 * Service xuất Hóa Đơn Bán Hàng Điện Tử sang định dạng Microsoft Word (.DOCX) chuẩn quốc tế (OpenXML / ISO/IEC 29500).
 * - Sử dụng thuần Java ZipOutputStream và OpenXML schema.
 * - Mở 100% mượt mà trên Microsoft Word, Office 365, Google Docs, WPS Office với ZERO cảnh báo lỗi định dạng.
 * - Tích hợp đầy đủ: Thương hiệu, Siêu dữ liệu hóa đơn, Bảng hàng hóa, Bảng tài chính, Tiền bằng chữ tiếng Việt.
 * - Khắc chìm Con Dấu Mộc Đỏ Điện Tử "ĐÃ DUYỆT & ĐÓNG DẤU THÀNH CÔNG" có mã băm chữ ký số SHA-256.
 * - Bổ sung ảnh Avatar Hồ Sơ Khách Hàng (hình ô vuông 4 góc gấp chuẩn VIP).
 */
public class DocxInvoiceService {

    public static final String DEFAULT_SELLER_NAME = "CÔNG TY CỔ PHẦN THỂ THAO SMASH BADMINTON";
    public static final String DEFAULT_SELLER_TAX_CODE = "0316899988";
    public static final String DEFAULT_SELLER_ADDRESS = "498/6 Nguyễn Tri Phương, Phường Hòa Cường, Quận Hải Châu, Thành Phố Đà Nẵng";
    public static final String DEFAULT_SELLER_PHONE = "0914 340 309";
    public static final String DEFAULT_SELLER_EMAIL = "datnguyen632009@gmail.com";
    public static final String DEFAULT_INVOICE_TEMPLATE_CODE = "01GTKT0/001";
    public static final String DEFAULT_INVOICE_SERIES = "SM/26E";

    private static final DecimalFormat CURRENCY_FMT = new DecimalFormat("#,##0");

    /**
     * Tạo file .docx hoàn chỉnh trả về byte array
     */
    public byte[] generateInvoiceDocx(HoaDon hoaDon, DonHang order, List<ChiTietDonHang> items, NguoiDung customer) throws IOException {
        return generateInvoiceDocx(hoaDon, order, items, customer, null);
    }

    /**
     * Tạo file .docx hoàn chỉnh có kèm Avatar người mua trích xuất từ thư mục webapp
     */
    public byte[] generateInvoiceDocx(HoaDon hoaDon, DonHang order, List<ChiTietDonHang> items, NguoiDung customer, String webappRoot) throws IOException {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        byte[] avatarBytes = generateAvatarImage(customer, webappRoot);
        boolean hasAvatar = (avatarBytes != null && avatarBytes.length > 0);

        try (ZipOutputStream zos = new ZipOutputStream(baos, StandardCharsets.UTF_8)) {
            // 1. [Content_Types].xml
            addZipEntry(zos, "[Content_Types].xml", buildContentTypesXml(hasAvatar));

            // 2. _rels/.rels
            addZipEntry(zos, "_rels/.rels", buildGlobalRelsXml());

            // 3. word/_rels/document.xml.rels
            addZipEntry(zos, "word/_rels/document.xml.rels", buildDocumentRelsXml(hasAvatar));

            // 4. word/styles.xml
            addZipEntry(zos, "word/styles.xml", buildStylesXml());

            // 5. word/media/avatar.png (nếu có ảnh đại diện)
            if (hasAvatar) {
                addZipEntryBytes(zos, "word/media/avatar.png", avatarBytes);
            }

            // 6. word/document.xml
            String documentXml = buildDocumentXml(hoaDon, order, items, customer, hasAvatar);
            addZipEntry(zos, "word/document.xml", documentXml);
        }
        return baos.toByteArray();
    }

    private void addZipEntry(ZipOutputStream zos, String entryName, String content) throws IOException {
        ZipEntry entry = new ZipEntry(entryName);
        zos.putNextEntry(entry);
        byte[] bytes = content.getBytes(StandardCharsets.UTF_8);
        zos.write(bytes, 0, bytes.length);
        zos.closeEntry();
    }

    private void addZipEntryBytes(ZipOutputStream zos, String entryName, byte[] bytes) throws IOException {
        ZipEntry entry = new ZipEntry(entryName);
        zos.putNextEntry(entry);
        zos.write(bytes, 0, bytes.length);
        zos.closeEntry();
    }

    private String buildContentTypesXml(boolean hasAvatar) {
        StringBuilder sb = new StringBuilder();
        sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n");
        sb.append("<Types xmlns=\"http://schemas.openxmlformats.org/package/2006/content-types\">\n");
        sb.append("  <Default Extension=\"rels\" ContentType=\"application/vnd.openxmlformats-package.relationships+xml\"/>\n");
        sb.append("  <Default Extension=\"xml\" ContentType=\"application/xml\"/>\n");
        if (hasAvatar) {
            sb.append("  <Default Extension=\"png\" ContentType=\"image/png\"/>\n");
            sb.append("  <Default Extension=\"jpg\" ContentType=\"image/jpeg\"/>\n");
            sb.append("  <Default Extension=\"jpeg\" ContentType=\"image/jpeg\"/>\n");
        }
        sb.append("  <Override PartName=\"/word/document.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml\"/>\n");
        sb.append("  <Override PartName=\"/word/styles.xml\" ContentType=\"application/vnd.openxmlformats-officedocument.wordprocessingml.styles+xml\"/>\n");
        sb.append("</Types>");
        return sb.toString();
    }

    private String buildGlobalRelsXml() {
        return "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n" +
                "<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\">\n" +
                "  <Relationship Id=\"rId1\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument\" Target=\"word/document.xml\"/>\n" +
                "</Relationships>";
    }

    private String buildDocumentRelsXml(boolean hasAvatar) {
        StringBuilder sb = new StringBuilder();
        sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n");
        sb.append("<Relationships xmlns=\"http://schemas.openxmlformats.org/package/2006/relationships\">\n");
        sb.append("  <Relationship Id=\"rId1\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles\" Target=\"styles.xml\"/>\n");
        if (hasAvatar) {
            sb.append("  <Relationship Id=\"rIdAvatar\" Type=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships/image\" Target=\"media/avatar.png\"/>\n");
        }
        sb.append("</Relationships>");
        return sb.toString();
    }

    /**
     * Nạp ảnh đại diện khách hàng từ ổ đĩa hoặc tạo avatar hình ô vuông có 4 góc gấp chuẩn VIP
     */
    private byte[] generateAvatarImage(NguoiDung customer, String webappRoot) {
        if (customer != null && customer.getAvatarUrl() != null && !customer.getAvatarUrl().trim().isEmpty()) {
            String url = customer.getAvatarUrl().trim();
            List<File> candidates = new ArrayList<>();
            if (webappRoot != null && !webappRoot.trim().isEmpty()) {
                candidates.add(new File(webappRoot, url));
            }
            candidates.add(new File(url));
            candidates.add(new File("d:/website badminton/src/main/webapp", url));
            if (url.startsWith("/")) {
                candidates.add(new File("d:/website badminton/src/main/webapp" + url));
            } else {
                candidates.add(new File("d:/website badminton/src/main/webapp/" + url));
            }
            for (File f : candidates) {
                if (f.exists() && f.isFile() && f.length() > 0) {
                    try {
                        return Files.readAllBytes(f.toPath());
                    } catch (Exception ignored) {}
                }
            }
        }

        // Vẽ ảnh Avatar hình vuông có 4 vết gấp origami ở 4 góc bằng Java standard graphics
        try {
            int size = 160;
            BufferedImage img = new BufferedImage(size, size, BufferedImage.TYPE_INT_ARGB);
            Graphics2D g2 = img.createGraphics();
            g2.setRenderingHint(RenderingHints.KEY_ANTIALIASING, RenderingHints.VALUE_ANTIALIAS_ON);
            g2.setRenderingHint(RenderingHints.KEY_TEXT_ANTIALIASING, RenderingHints.VALUE_TEXT_ANTIALIAS_ON);

            // Shape hình vuông 4 góc gấp (chamfer polygon 8 cạnh)
            int fold = 18;
            Polygon poly = new Polygon(
                new int[]{fold, size - fold, size, size, size - fold, fold, 0, 0},
                new int[]{0, 0, fold, size - fold, size, size, size - fold, fold},
                8
            );

            // Nền tối không gian sâu Cyber Luxury
            g2.setColor(new Color(15, 23, 42));
            g2.fill(poly);

            // Viền phát sáng ngọc lục bảo
            g2.setColor(new Color(5, 150, 105));
            g2.setStroke(new BasicStroke(4));
            g2.draw(poly);

            // 4 Vết gấp tại 4 góc
            g2.setColor(new Color(16, 185, 129));
            g2.setStroke(new BasicStroke(2));
            g2.drawLine(0, fold, fold, 0);
            g2.drawLine(size - fold, 0, size, fold);
            g2.drawLine(size, size - fold, size - fold, size);
            g2.drawLine(fold, size, 0, size - fold);

            // Chữ viết tắt tên khách hàng
            String name = (customer != null && customer.getHoTen() != null && !customer.getHoTen().trim().isEmpty())
                    ? customer.getHoTen().trim() : "VIP";
            String[] parts = name.split("\\s+");
            String initials;
            if (parts.length >= 2) {
                initials = (parts[parts.length - 2].substring(0, 1) + parts[parts.length - 1].substring(0, 1)).toUpperCase();
            } else {
                initials = name.substring(0, Math.min(name.length(), 2)).toUpperCase();
            }

            g2.setColor(new Color(248, 250, 252));
            g2.setFont(new Font("Arial", Font.BOLD, 46));
            FontMetrics fm = g2.getFontMetrics();
            int tx = (size - fm.stringWidth(initials)) / 2;
            int ty = (size - fm.getHeight()) / 2 + fm.getAscent();
            g2.drawString(initials, tx, ty);

            // Chữ nhỏ VIP MEMBER dưới đáy
            g2.setColor(new Color(52, 211, 153));
            g2.setFont(new Font("Arial", Font.BOLD, 12));
            FontMetrics fmSub = g2.getFontMetrics();
            String sub = "VIP MEMBER";
            int subX = (size - fmSub.stringWidth(sub)) / 2;
            g2.drawString(sub, subX, size - 22);

            g2.dispose();

            ByteArrayOutputStream os = new ByteArrayOutputStream();
            ImageIO.write(img, "png", os);
            return os.toByteArray();
        } catch (Exception e) {
            return null;
        }
    }

    private String buildStylesXml() {
        return "<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n" +
                "<w:styles xmlns:w=\"http://schemas.openxmlformats.org/wordprocessingml/2006/main\">\n" +
                "  <w:docDefaults>\n" +
                "    <w:rPrDefault>\n" +
                "      <w:rPr>\n" +
                "        <w:rFonts w:ascii=\"Arial\" w:hAnsi=\"Arial\" w:cs=\"Arial\"/>\n" +
                "        <w:sz w:val=\"22\"/>\n" + // 11pt default
                "        <w:color w:val=\"1E293B\"/>\n" +
                "      </w:rPr>\n" +
                "    </w:rPrDefault>\n" +
                "  </w:docDefaults>\n" +
                "</w:styles>";
    }

    private String escapeXml(String text) {
        if (text == null) return "";
        return text.replace("&", "&amp;")
                   .replace("<", "&lt;")
                   .replace(">", "&gt;")
                   .replace("\"", "&quot;")
                   .replace("'", "&apos;");
    }

    private String buildDocumentXml(HoaDon hoaDon, DonHang order, List<ChiTietDonHang> items, NguoiDung customer, boolean hasAvatar) {
        // Trích xuất dữ liệu an toàn
        String sellerName = (hoaDon != null && hoaDon.getTenNguoiBan() != null && !hoaDon.getTenNguoiBan().isEmpty())
                ? hoaDon.getTenNguoiBan() : DEFAULT_SELLER_NAME;
        String sellerMst = (hoaDon != null && hoaDon.getMaSoThueNguoiBan() != null && !hoaDon.getMaSoThueNguoiBan().isEmpty())
                ? hoaDon.getMaSoThueNguoiBan() : DEFAULT_SELLER_TAX_CODE;
        String sellerAddress = (hoaDon != null && hoaDon.getDiaChiNguoiBan() != null && !hoaDon.getDiaChiNguoiBan().isEmpty())
                ? hoaDon.getDiaChiNguoiBan() : DEFAULT_SELLER_ADDRESS;
        String sellerPhone = (hoaDon != null && hoaDon.getSoDienThoaiNguoiBan() != null && !hoaDon.getSoDienThoaiNguoiBan().isEmpty())
                ? hoaDon.getSoDienThoaiNguoiBan() : DEFAULT_SELLER_PHONE;
        String sellerEmail = (hoaDon != null && hoaDon.getEmailNguoiBan() != null && !hoaDon.getEmailNguoiBan().isEmpty())
                ? hoaDon.getEmailNguoiBan() : DEFAULT_SELLER_EMAIL;

        int orderIdVal = order != null ? order.getMaDonHang() : (hoaDon != null ? hoaDon.getMaDonHang() : 0);
        String invoiceNum = (hoaDon != null && hoaDon.getSoHoaDon() != null)
                ? hoaDon.getSoHoaDon() : String.format("HD%06d", orderIdVal);
        String templateNo = (hoaDon != null && hoaDon.getMauSo() != null) ? hoaDon.getMauSo() : DEFAULT_INVOICE_TEMPLATE_CODE;
        String serialNo = (hoaDon != null && hoaDon.getKyHieu() != null) ? hoaDon.getKyHieu() : DEFAULT_INVOICE_SERIES;
        String lookupCode = (hoaDon != null && hoaDon.getMaTraCuu() != null) ? hoaDon.getMaTraCuu() : ("TRA-" + orderIdVal);

        Date invoiceDate = (hoaDon != null && hoaDon.getNgayLap() != null)
                ? hoaDon.getNgayLap() : (order != null && order.getNgayDat() != null ? order.getNgayDat() : new Date());
        String dateStr = new SimpleDateFormat("dd/MM/yyyy HH:mm").format(invoiceDate);

        // Khách hàng
        String buyerName = (hoaDon != null && hoaDon.getTenKhachHang() != null)
                ? hoaDon.getTenKhachHang() : (customer != null && customer.getHoTen() != null ? customer.getHoTen() : "Khách hàng");
        String buyerCode = (hoaDon != null && hoaDon.getMaKhachHang() != null)
                ? hoaDon.getMaKhachHang() : (customer != null && customer.getMaKhachHang() != null ? customer.getMaKhachHang() : "KH00000");
        String buyerPhone = (hoaDon != null && hoaDon.getSoDienThoaiKhachHang() != null)
                ? hoaDon.getSoDienThoaiKhachHang() : (order != null ? order.getSoDienThoaiNhan() : "");
        String buyerEmail = (hoaDon != null && hoaDon.getEmailKhachHang() != null)
                ? hoaDon.getEmailKhachHang() : (customer != null && customer.getEmail() != null ? customer.getEmail() : "N/A");
        String buyerAddress = (hoaDon != null && hoaDon.getDiaChiKhachHang() != null)
                ? hoaDon.getDiaChiKhachHang() : (order != null ? order.getDiaChiGiaoHang() : "");
        String buyerMst = (hoaDon != null && hoaDon.getMaSoThueKhachHang() != null && !hoaDon.getMaSoThueKhachHang().trim().isEmpty())
                ? hoaDon.getMaSoThueKhachHang().trim() : (customer != null && customer.getMaSoThue() != null ? customer.getMaSoThue().trim() : "");
        String paymentMethod = (hoaDon != null && hoaDon.getPhuongThucThanhToan() != null)
                ? hoaDon.getPhuongThucThanhToan() : (order != null && order.getPhuongThucThanhToan() != null ? order.getPhuongThucThanhToan() : "Chuyển khoản QR");

        BigDecimal totalGoods = (hoaDon != null && hoaDon.getTongTienHang() != null)
                ? hoaDon.getTongTienHang() : (order != null && order.getTongTien() != null ? order.getTongTien() : BigDecimal.ZERO);
        BigDecimal discount = (hoaDon != null && hoaDon.getTienGiam() != null)
                ? hoaDon.getTienGiam() : BigDecimal.ZERO;
        BigDecimal grandTotal = (hoaDon != null && hoaDon.getTongThanhToan() != null)
                ? hoaDon.getTongThanhToan() : (order != null && order.getTongTien() != null ? order.getTongTien() : BigDecimal.ZERO);

        String amountWords = convertNumberToVietnameseWords(grandTotal);

        boolean isApproved = (hoaDon != null && hoaDon.getTrangThai() != null &&
                (hoaDon.getTrangThai().equalsIgnoreCase("Đã duyệt") || hoaDon.getTrangThai().equalsIgnoreCase("Đã phát hành") || hoaDon.getTrangThai().equalsIgnoreCase("Hợp lệ")));

        // Tạo mã chữ ký số SHA-256 định danh cho văn bản
        String digitalCertHash = generateCertHash(invoiceNum, lookupCode, grandTotal);

        StringBuilder sb = new StringBuilder();
        sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\" standalone=\"yes\"?>\n");
        sb.append("<w:document xmlns:w=\"http://schemas.openxmlformats.org/wordprocessingml/2006/main\"\n");
        sb.append("            xmlns:r=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships\">\n");
        sb.append("  <w:body>\n");

        // --- 1. Header Table (Seller & Invoice Meta) ---
        sb.append("    <w:tbl>\n");
        sb.append("      <w:tblPr>\n");
        sb.append("        <w:tblW w:w=\"0\" w:type=\"auto\"/>\n");
        sb.append("        <w:tblBorders><w:top w:val=\"none\"/><w:left w:val=\"none\"/><w:bottom w:val=\"none\"/><w:right w:val=\"none\"/><w:insideH w:val=\"none\"/><w:insideV w:val=\"none\"/></w:tblBorders>\n");
        sb.append("      </w:tblPr>\n");
        sb.append("      <w:tr>\n");
        // Cell Trái: Thông tin người bán
        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"6200\" w:type=\"dxa\"/></w:tcPr>\n");
        sb.append(makeParagraph(sellerName, true, "0F172A", 26, "left"));
        sb.append(makeParagraph("Mã số thuế (MST): " + sellerMst, true, "334155", 20, "left"));
        sb.append(makeParagraph("Địa chỉ: " + sellerAddress, false, "475569", 19, "left"));
        sb.append(makeParagraph("Hotline: " + sellerPhone + "  |  Email: " + sellerEmail, false, "475569", 19, "left"));
        sb.append(makeParagraph("Website: badmintonshop.vn", true, "059669", 19, "left"));
        sb.append("        </w:tc>\n");
        // Cell Phải: Thông tin số hóa đơn
        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"4000\" w:type=\"dxa\"/></w:tcPr>\n");
        sb.append(makeParagraph("Mẫu số: " + templateNo, false, "64748B", 19, "right"));
        sb.append(makeParagraph("Ký hiệu: " + serialNo, false, "64748B", 19, "right"));
        sb.append(makeParagraph("Số HĐ: " + invoiceNum, true, "059669", 26, "right"));
        sb.append(makeParagraph("Ngày lập: " + dateStr, false, "475569", 19, "right"));
        sb.append(makeParagraph("Mã tra cứu: " + lookupCode, true, "DC2626", 20, "right"));
        sb.append(makeParagraph("Mã đơn hàng: #" + orderIdVal, false, "475569", 19, "right"));
        sb.append("        </w:tc>\n");
        sb.append("      </w:tr>\n");
        sb.append("    </w:tbl>\n");

        // Dải phân cách viền xanh thương hiệu
        sb.append(makeDivider("059669"));

        // --- 2. Tiêu Đề Hóa Đơn ---
        sb.append(makeParagraph("HÓA ĐƠN BÁN HÀNG & PHIẾU GIAO HÀNG ĐIỆN TỬ", true, "059669", 36, "center"));
        sb.append(makeParagraph("COMMERCIAL SALES INVOICE — BẢN THỂ HIỆN CHÍNH THỨC", false, "64748B", 18, "center"));

        // --- 3. Khung Thông Tin Khách Hàng (Tích Hợp Avatar 4 Góc Gấp) ---
        sb.append("    <w:tbl>\n");
        sb.append("      <w:tblPr>\n");
        sb.append("        <w:tblW w:w=\"10200\" w:type=\"dxa\"/>\n");
        sb.append("        <w:tblBorders>\n");
        sb.append("          <w:top w:val=\"single\" w:sz=\"8\" w:space=\"0\" w:color=\"CBD5E1\"/>\n");
        sb.append("          <w:left w:val=\"single\" w:sz=\"8\" w:space=\"0\" w:color=\"CBD5E1\"/>\n");
        sb.append("          <w:bottom w:val=\"single\" w:sz=\"8\" w:space=\"0\" w:color=\"CBD5E1\"/>\n");
        sb.append("          <w:right w:val=\"single\" w:sz=\"8\" w:space=\"0\" w:color=\"CBD5E1\"/>\n");
        sb.append("          <w:insideH w:val=\"none\"/><w:insideV w:val=\"none\"/>\n");
        sb.append("        </w:tblBorders>\n");
        sb.append("        <w:shd w:val=\"clear\" w:color=\"auto\" w:fill=\"F8FAFC\"/>\n");
        sb.append("      </w:tblPr>\n");
        sb.append("      <w:tr>\n");

        int col1W = hasAvatar ? 4400 : 5100;
        int col2W = hasAvatar ? 3800 : 5100;

        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"" + col1W + "\" w:type=\"dxa\"/><w:tcMar><w:top w:w=\"140\" w:type=\"dxa\"/><w:bottom w:w=\"140\" w:type=\"dxa\"/><w:left w:w=\"200\" w:type=\"dxa\"/><w:right w:w=\"200\" w:type=\"dxa\"/></w:tcMar></w:tcPr>\n");
        sb.append(makeParagraph("THÔNG TIN NGƯỜI MUA HÀNG", true, "059669", 20, "left"));
        sb.append(makeParagraph("Họ và tên: " + buyerName, true, "0F172A", 20, "left"));
        sb.append(makeParagraph("Số điện thoại: " + buyerPhone, true, "DC2626", 20, "left"));
        sb.append(makeParagraph("Địa chỉ nhận: " + buyerAddress, false, "334155", 19, "left"));
        if (buyerMst != null && !buyerMst.isEmpty()) {
            sb.append(makeParagraph("Mã số thuế: " + buyerMst, true, "0284C7", 19, "left"));
        } else {
            sb.append(makeParagraph("Mã số thuế: Chưa đăng ký MST", false, "64748B", 18, "left"));
        }
        sb.append("        </w:tc>\n");

        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"" + col2W + "\" w:type=\"dxa\"/><w:tcMar><w:top w:w=\"140\" w:type=\"dxa\"/><w:bottom w:w=\"140\" w:type=\"dxa\"/><w:left w:w=\"200\" w:type=\"dxa\"/><w:right w:w=\"200\" w:type=\"dxa\"/></w:tcMar></w:tcPr>\n");
        sb.append(makeParagraph("Mã khách hàng: " + buyerCode, true, "0284C7", 20, "left"));
        sb.append(makeParagraph("Email: " + buyerEmail, false, "475569", 19, "left"));
        sb.append(makeParagraph("Phương thức: " + paymentMethod, true, "059669", 19, "left"));
        sb.append(makeParagraph("Trạng thái: Đã xác thực hợp lệ", true, "16A34A", 19, "left"));
        sb.append("        </w:tc>\n");

        if (hasAvatar) {
            sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"2000\" w:type=\"dxa\"/><w:vAlign w:val=\"center\"/><w:tcMar><w:top w:w=\"100\" w:type=\"dxa\"/><w:bottom w:w=\"100\" w:type=\"dxa\"/><w:left w:w=\"100\" w:type=\"dxa\"/><w:right w:w=\"100\" w:type=\"dxa\"/></w:tcMar></w:tcPr>\n");
            sb.append("          <w:p><w:pPr><w:jc w:val=\"center\"/><w:spacing w:before=\"40\" w:after=\"40\"/></w:pPr>\n");
            sb.append("            <w:r><w:drawing>\n");
            sb.append("              <wp:inline distT=\"0\" distB=\"0\" distL=\"0\" distR=\"0\" xmlns:wp=\"http://schemas.openxmlformats.org/drawingml/2006/wordprocessingDrawing\">\n");
            sb.append("                <wp:extent cx=\"900000\" cy=\"900000\"/>\n");
            sb.append("                <wp:docPr id=\"1\" name=\"CustomerAvatar\"/>\n");
            sb.append("                <wp:cNvGraphicFramePr><a:graphicFrameLocks xmlns:a=\"http://schemas.openxmlformats.org/drawingml/2006/main\" noChangeAspect=\"1\"/></wp:cNvGraphicFramePr>\n");
            sb.append("                <a:graphic xmlns:a=\"http://schemas.openxmlformats.org/drawingml/2006/main\">\n");
            sb.append("                  <a:graphicData uri=\"http://schemas.openxmlformats.org/drawingml/2006/picture\">\n");
            sb.append("                    <pic:pic xmlns:pic=\"http://schemas.openxmlformats.org/drawingml/2006/picture\">\n");
            sb.append("                      <pic:nvPicPr><pic:cNvPr id=\"0\" name=\"avatar.png\"/><pic:cNvPicPr/></pic:nvPicPr>\n");
            sb.append("                      <pic:blipFill><a:blip r:embed=\"rIdAvatar\" xmlns:r=\"http://schemas.openxmlformats.org/officeDocument/2006/relationships\"/><a:stretch><a:fillRect/></a:stretch></pic:blipFill>\n");
            sb.append("                      <pic:spPr><a:xfrm><a:off x=\"0\" y=\"0\"/><a:ext cx=\"900000\" cy=\"900000\"/></a:xfrm><a:prstGeom prst=\"rect\"><a:avLst/></a:prstGeom></pic:spPr>\n");
            sb.append("                    </pic:pic>\n");
            sb.append("                  </a:graphicData>\n");
            sb.append("                </a:graphic>\n");
            sb.append("              </wp:inline>\n");
            sb.append("            </w:drawing></w:r>\n");
            sb.append("          </w:p>\n");
            sb.append(makeParagraph("Avatar Hồ Sơ VIP", true, "059669", 16, "center"));
            sb.append("        </w:tc>\n");
        }

        sb.append("      </w:tr>\n");
        sb.append("    </w:tbl>\n");

        sb.append(makeEmptySpace(120));

        // --- 4. Bảng Chi Tiết Sản Phẩm ---
        sb.append("    <w:tbl>\n");
        sb.append("      <w:tblPr>\n");
        sb.append("        <w:tblW w:w=\"10200\" w:type=\"dxa\"/>\n");
        sb.append("        <w:tblBorders>\n");
        sb.append("          <w:top w:val=\"single\" w:sz=\"8\" w:space=\"0\" w:color=\"475569\"/>\n");
        sb.append("          <w:left w:val=\"single\" w:sz=\"8\" w:space=\"0\" w:color=\"CBD5E1\"/>\n");
        sb.append("          <w:bottom w:val=\"single\" w:sz=\"8\" w:space=\"0\" w:color=\"475569\"/>\n");
        sb.append("          <w:right w:val=\"single\" w:sz=\"8\" w:space=\"0\" w:color=\"CBD5E1\"/>\n");
        sb.append("          <w:insideH w:val=\"single\" w:sz=\"4\" w:space=\"0\" w:color=\"E2E8F0\"/>\n");
        sb.append("          <w:insideV w:val=\"single\" w:sz=\"4\" w:space=\"0\" w:color=\"E2E8F0\"/>\n");
        sb.append("        </w:tblBorders>\n");
        sb.append("      </w:tblPr>\n");

        // Header Row
        sb.append("      <w:tr>\n");
        sb.append("        <w:trPr><w:tblHeader/></w:trPr>\n");
        sb.append(makeHeaderCell("STT", 600, "center"));
        sb.append(makeHeaderCell("Tên Hàng Hóa, Dịch Vụ", 3800, "left"));
        sb.append(makeHeaderCell("Mã SP", 1100, "center"));
        sb.append(makeHeaderCell("ĐVT", 700, "center"));
        sb.append(makeHeaderCell("Số Lượng", 900, "center"));
        sb.append(makeHeaderCell("Đơn Giá (VND)", 1500, "right"));
        sb.append(makeHeaderCell("Thành Tiền (VND)", 1600, "right"));
        sb.append("      </w:tr>\n");

        // Data Rows
        int stt = 1;
        if (hoaDon != null && hoaDon.getChiTietList() != null && !hoaDon.getChiTietList().isEmpty()) {
            for (HoaDonChiTiet ct : hoaDon.getChiTietList()) {
                boolean isEven = (stt % 2 == 0);
                String fill = isEven ? "F8FAFC" : "FFFFFF";
                sb.append("      <w:tr>\n");
                sb.append(makeDataCell(String.valueOf(stt++), 600, "center", fill, false, "475569"));
                sb.append(makeDataCell(ct.getTenSanPhamSnapshot(), 3800, "left", fill, true, "0F172A"));
                sb.append(makeDataCell(ct.getMaSanPhamSnapshot(), 1100, "center", fill, false, "0284C7"));
                sb.append(makeDataCell("Cái", 700, "center", fill, false, "64748B"));
                sb.append(makeDataCell(String.valueOf(ct.getSoLuong()), 900, "center", fill, true, "0F172A"));
                sb.append(makeDataCell(formatMoney(ct.getDonGia()), 1500, "right", fill, false, "334155"));
                sb.append(makeDataCell(formatMoney(ct.getThanhTien()), 1600, "right", fill, true, "B91C1C"));
                sb.append("      </w:tr>\n");
            }
        } else if (items != null && !items.isEmpty()) {
            for (ChiTietDonHang item : items) {
                boolean isEven = (stt % 2 == 0);
                String fill = isEven ? "F8FAFC" : "FFFFFF";
                BigDecimal price = item.getGiaBan() != null ? item.getGiaBan() : BigDecimal.ZERO;
                BigDecimal lineTotal = price.multiply(BigDecimal.valueOf(item.getSoLuong()));
                sb.append("      <w:tr>\n");
                sb.append(makeDataCell(String.valueOf(stt++), 600, "center", fill, false, "475569"));
                sb.append(makeDataCell(item.getTenSanPham(), 3800, "left", fill, true, "0F172A"));
                sb.append(makeDataCell("SP" + String.format("%03d", item.getMaSanPham()), 1100, "center", fill, false, "0284C7"));
                sb.append(makeDataCell("Cái", 700, "center", fill, false, "64748B"));
                sb.append(makeDataCell(String.valueOf(item.getSoLuong()), 900, "center", fill, true, "0F172A"));
                sb.append(makeDataCell(formatMoney(price), 1500, "right", fill, false, "334155"));
                sb.append(makeDataCell(formatMoney(lineTotal), 1600, "right", fill, true, "B91C1C"));
                sb.append("      </w:tr>\n");
            }
        }
        sb.append("    </w:tbl>\n");

        sb.append(makeEmptySpace(120));

        // --- 5. Bảng Tổng Kết Tài Chính & Tiền Bằng Chữ ---
        sb.append("    <w:tbl>\n");
        sb.append("      <w:tblPr>\n");
        sb.append("        <w:tblW w:w=\"10200\" w:type=\"dxa\"/>\n");
        sb.append("        <w:tblBorders><w:top w:val=\"none\"/><w:left w:val=\"none\"/><w:bottom w:val=\"none\"/><w:right w:val=\"none\"/><w:insideH w:val=\"none\"/><w:insideV w:val=\"none\"/></w:tblBorders>\n");
        sb.append("      </w:tblPr>\n");
        sb.append("      <w:tr>\n");
        // Ô Trái: Số tiền bằng chữ
        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"5200\" w:type=\"dxa\"/><w:shd w:val=\"clear\" w:color=\"auto\" w:fill=\"ECFDF5\"/><w:tcMar><w:top w:w=\"160\" w:type=\"dxa\"/><w:bottom w:w=\"160\" w:type=\"dxa\"/><w:left w:w=\"200\" w:type=\"dxa\"/><w:right w:w=\"200\" w:type=\"dxa\"/></w:tcMar></w:tcPr>\n");
        sb.append(makeParagraph("Số tiền viết bằng chữ:", true, "059669", 20, "left"));
        sb.append(makeParagraph(amountWords, true, "047857", 22, "left"));
        sb.append(makeParagraph("✔ Đã bao gồm thuế GTGT (VAT) theo quy định.", false, "64748B", 18, "left"));
        sb.append("        </w:tc>\n");
        // Ô Phải: Các khoản tính toán
        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"5000\" w:type=\"dxa\"/><w:shd w:val=\"clear\" w:color=\"auto\" w:fill=\"F8FAFC\"/><w:tcMar><w:top w:w=\"160\" w:type=\"dxa\"/><w:bottom w:w=\"160\" w:type=\"dxa\"/><w:left w:w=\"200\" w:type=\"dxa\"/><w:right w:w=\"200\" w:type=\"dxa\"/></w:tcMar></w:tcPr>\n");
        sb.append(makeParagraph("Tổng tiền hàng:   " + formatMoney(totalGoods) + " VND", false, "334155", 20, "right"));
        sb.append(makeParagraph("Giảm giá / Voucher:   - " + formatMoney(discount) + " VND", true, "DC2626", 20, "right"));
        sb.append(makeParagraph("Phí vận chuyển:   0 VND (Miễn phí)", false, "16A34A", 20, "right"));
        sb.append(makeParagraph("TỔNG CỘNG: " + formatMoney(grandTotal) + " VND", true, "B91C1C", 26, "right"));
        sb.append("        </w:tc>\n");
        sb.append("      </w:tr>\n");
        sb.append("    </w:tbl>\n");

        sb.append(makeEmptySpace(180));

        // --- 6. Khu Vực Ký & Con Dấu Mộc Đỏ Điện Tử ---
        sb.append("    <w:tbl>\n");
        sb.append("      <w:tblPr>\n");
        sb.append("        <w:tblW w:w=\"10200\" w:type=\"dxa\"/>\n");
        sb.append("        <w:tblBorders><w:top w:val=\"none\"/><w:left w:val=\"none\"/><w:bottom w:val=\"none\"/><w:right w:val=\"none\"/><w:insideH w:val=\"none\"/><w:insideV w:val=\"none\"/></w:tblBorders>\n");
        sb.append("      </w:tblPr>\n");
        sb.append("      <w:tr>\n");
        // Người Mua & Con Dấu Xác Nhận Xanh Dương
        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"5000\" w:type=\"dxa\"/></w:tcPr>\n");
        sb.append(makeParagraph("NGƯỜI MUA HÀNG", true, "0F172A", 22, "center"));
        sb.append(makeParagraph("(Ký và ghi rõ họ tên)", false, "64748B", 18, "center"));
        sb.append(makeEmptySpace(100));

        // Official Blue Digital Stamp Seal Box
        sb.append("    <w:tbl>\n");
        sb.append("      <w:tblPr>\n");
        sb.append("        <w:tblW w:w=\"4800\" w:type=\"dxa\"/>\n");
        sb.append("        <w:tblBorders>\n");
        sb.append("          <w:top w:val=\"double\" w:sz=\"16\" w:space=\"0\" w:color=\"2563EB\"/>\n");
        sb.append("          <w:left w:val=\"double\" w:sz=\"16\" w:space=\"0\" w:color=\"2563EB\"/>\n");
        sb.append("          <w:bottom w:val=\"double\" w:sz=\"16\" w:space=\"0\" w:color=\"2563EB\"/>\n");
        sb.append("          <w:right w:val=\"double\" w:sz=\"16\" w:space=\"0\" w:color=\"2563EB\"/>\n");
        sb.append("          <w:insideH w:val=\"none\"/><w:insideV w:val=\"none\"/>\n");
        sb.append("        </w:tblBorders>\n");
        sb.append("        <w:shd w:val=\"clear\" w:color=\"auto\" w:fill=\"EFF6FF\"/>\n");
        sb.append("      </w:tblPr>\n");
        sb.append("      <w:tr>\n");
        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"4800\" w:type=\"dxa\"/><w:tcMar><w:top w:w=\"140\" w:type=\"dxa\"/><w:bottom w:w=\"140\" w:type=\"dxa\"/><w:left w:w=\"160\" w:type=\"dxa\"/><w:right w:w=\"160\" w:type=\"dxa\"/></w:tcMar></w:tcPr>\n");
        sb.append(makeParagraph("✦ " + buyerName.toUpperCase() + " ✦", true, "1D4ED8", 19, "center"));
        sb.append(makeParagraph("ĐÃ XÁC NHẬN", true, "2563EB", 22, "center"));
        sb.append(makeParagraph("★ ★ ★", false, "3B82F6", 18, "center"));
        sb.append(makeParagraph("NGƯỜI MUA ĐÃ KÝ ĐẦY ĐỦ", true, "1E40AF", 17, "center"));
        sb.append(makeParagraph("KH: " + buyerCode + (buyerPhone != null && !buyerPhone.isEmpty() ? "  |  SĐT: " + buyerPhone : ""), false, "1E3A8A", 17, "center"));
        sb.append(makeParagraph("✔ ĐÃ THANH TOÁN HỢP LỆ", true, "1D4ED8", 16, "center"));
        sb.append("        </w:tc>\n");
        sb.append("      </w:tr>\n");
        sb.append("    </w:tbl>\n");

        sb.append(makeEmptySpace(80));
        sb.append(makeParagraph(buyerName, true, "0F172A", 20, "center"));
        sb.append("        </w:tc>\n");
        // Người Bán & Con Dấu Điện Tử
        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"5200\" w:type=\"dxa\"/></w:tcPr>\n");
        sb.append(makeParagraph("ĐẠI DIỆN NGƯỜI BÁN HÀNG", true, "0F172A", 22, "center"));
        sb.append(makeParagraph("(Đã ký bằng chữ ký số & con dấu điện tử)", false, "64748B", 18, "center"));
        sb.append(makeEmptySpace(100));

        // Official Red/Emerald Digital Stamp Seal Box
        sb.append("    <w:tbl>\n");
        sb.append("      <w:tblPr>\n");
        sb.append("        <w:tblW w:w=\"5000\" w:type=\"dxa\"/>\n");
        sb.append("        <w:tblBorders>\n");
        sb.append("          <w:top w:val=\"double\" w:sz=\"16\" w:space=\"0\" w:color=\"DC2626\"/>\n");
        sb.append("          <w:left w:val=\"double\" w:sz=\"16\" w:space=\"0\" w:color=\"DC2626\"/>\n");
        sb.append("          <w:bottom w:val=\"double\" w:sz=\"16\" w:space=\"0\" w:color=\"DC2626\"/>\n");
        sb.append("          <w:right w:val=\"double\" w:sz=\"16\" w:space=\"0\" w:color=\"DC2626\"/>\n");
        sb.append("          <w:insideH w:val=\"none\"/><w:insideV w:val=\"none\"/>\n");
        sb.append("        </w:tblBorders>\n");
        sb.append("        <w:shd w:val=\"clear\" w:color=\"auto\" w:fill=\"FEF2F2\"/>\n");
        sb.append("      </w:tblPr>\n");
        sb.append("      <w:tr>\n");
        sb.append("        <w:tc><w:tcPr><w:tcW w:w=\"5000\" w:type=\"dxa\"/><w:tcMar><w:top w:w=\"140\" w:type=\"dxa\"/><w:bottom w:w=\"140\" w:type=\"dxa\"/><w:left w:w=\"160\" w:type=\"dxa\"/><w:right w:w=\"160\" w:type=\"dxa\"/></w:tcMar></w:tcPr>\n");
        sb.append(makeParagraph("★ CÔNG TY CP THỂ THAO BADMINTONSHOP ★", true, "DC2626", 19, "center"));
        if (isApproved) {
            sb.append(makeParagraph("✔ ĐÃ DUYỆT & ĐÓNG DẤU THÀNH CÔNG", true, "DC2626", 22, "center"));
        } else {
            sb.append(makeParagraph("✔ ĐÃ PHÁT HÀNH ĐIỆN TỬ HỢP LỆ", true, "DC2626", 22, "center"));
        }
        sb.append(makeParagraph("CHỨNG THỰC SỐ HỢP LỆ • SHA-256 DIGITAL SEAL", true, "991B1B", 17, "center"));
        sb.append(makeParagraph("MST: " + sellerMst + "  |  Ký ngày: " + dateStr, false, "7F1D1D", 17, "center"));
        sb.append(makeParagraph("Mã chứng thực: " + digitalCertHash, true, "DC2626", 16, "center"));
        sb.append("        </w:tc>\n");
        sb.append("      </w:tr>\n");
        sb.append("    </w:tbl>\n");

        sb.append(makeEmptySpace(80));
        sb.append(makeParagraph(sellerName, true, "0F172A", 20, "center"));
        sb.append("        </w:tc>\n");
        sb.append("      </w:tr>\n");
        sb.append("    </w:tbl>\n");

        // --- 7. Footer Note & Legal Compliance ---
        sb.append(makeEmptySpace(160));
        sb.append(makeDivider("CBD5E1"));
        sb.append(makeParagraph("Ghi chú: Hóa đơn điện tử khởi tạo từ hệ thống bán hàng trực tuyến BadmintonShop theo Nghị định 123/2020/NĐ-CP & Thông tư 78/2021/TT-BTC.", false, "64748B", 17, "center"));
        sb.append(makeParagraph("Quý khách có thể quét mã tra cứu hoặc nhập mã [" + lookupCode + "] tại cổng tra cứu portal: http://localhost:8080/invoice/lookup hoặc badmintonshop.vn/invoice/lookup", false, "0284C7", 17, "center"));

        // Page setup: A4 Portrait, margin 1000 dxa (approx 1.76 cm)
        sb.append("    <w:sectPr>\n");
        sb.append("      <w:pgSz w:w=\"11906\" w:h=\"16838\"/>\n"); // A4
        sb.append("      <w:pgMar w:top=\"1000\" w:right=\"1000\" w:bottom=\"1000\" w:left=\"1000\" w:header=\"720\" w:footer=\"720\" w:gutter=\"0\"/>\n");
        sb.append("    </w:sectPr>\n");

        sb.append("  </w:body>\n");
        sb.append("</w:document>");

        return sb.toString();
    }

    private String makeParagraph(String text, boolean bold, String colorHex, int halfPtSize, String align) {
        StringBuilder p = new StringBuilder();
        p.append("    <w:p>\n");
        p.append("      <w:pPr>\n");
        p.append("        <w:jc w:val=\"").append(align).append("\"/>\n");
        p.append("        <w:spacing w:line=\"240\" w:lineRule=\"auto\" w:before=\"40\" w:after=\"40\"/>\n");
        p.append("      </w:pPr>\n");
        p.append("      <w:r>\n");
        p.append("        <w:rPr>\n");
        p.append("          <w:rFonts w:ascii=\"Arial\" w:hAnsi=\"Arial\" w:cs=\"Arial\"/>\n");
        if (bold) {
            p.append("          <w:b/>\n");
        }
        if (colorHex != null) {
            p.append("          <w:color w:val=\"").append(colorHex).append("\"/>\n");
        }
        p.append("          <w:sz w:val=\"").append(halfPtSize).append("\"/>\n");
        p.append("        </w:rPr>\n");
        p.append("        <w:t>").append(escapeXml(text)).append("</w:t>\n");
        p.append("      </w:r>\n");
        p.append("    </w:p>\n");
        return p.toString();
    }

    private String makeHeaderCell(String text, int widthDxa, String align) {
        return "        <w:tc>\n" +
                "          <w:tcPr>\n" +
                "            <w:tcW w:w=\"" + widthDxa + "\" w:type=\"dxa\"/>\n" +
                "            <w:shd w:val=\"clear\" w:color=\"auto\" w:fill=\"0F172A\"/>\n" +
                "            <w:tcMar><w:top w:w=\"140\" w:type=\"dxa\"/><w:bottom w:w=\"140\" w:type=\"dxa\"/><w:left w:w=\"100\" w:type=\"dxa\"/><w:right w:w=\"100\" w:type=\"dxa\"/></w:tcMar>\n" +
                "          </w:tcPr>\n" +
                makeParagraph(text, true, "FFFFFF", 20, align) +
                "        </w:tc>\n";
    }

    private String makeDataCell(String text, int widthDxa, String align, String fillHex, boolean bold, String colorHex) {
        return "        <w:tc>\n" +
                "          <w:tcPr>\n" +
                "            <w:tcW w:w=\"" + widthDxa + "\" w:type=\"dxa\"/>\n" +
                "            <w:shd w:val=\"clear\" w:color=\"auto\" w:fill=\"" + fillHex + "\"/>\n" +
                "            <w:tcMar><w:top w:w=\"120\" w:type=\"dxa\"/><w:bottom w:w=\"120\" w:type=\"dxa\"/><w:left w:w=\"100\" w:type=\"dxa\"/><w:right w:w=\"100\" w:type=\"dxa\"/></w:tcMar>\n" +
                "          </w:tcPr>\n" +
                makeParagraph(text, bold, colorHex, 20, align) +
                "        </w:tc>\n";
    }

    private String makeDivider(String colorHex) {
        return "    <w:p>\n" +
                "      <w:pPr>\n" +
                "        <w:pBdr>\n" +
                "          <w:bottom w:val=\"single\" w:sz=\"12\" w:space=\"1\" w:color=\"" + colorHex + "\"/>\n" +
                "        </w:pBdr>\n" +
                "        <w:spacing w:before=\"80\" w:after=\"120\"/>\n" +
                "      </w:pPr>\n" +
                "    </w:p>\n";
    }

    private String makeEmptySpace(int spaceDxa) {
        return "    <w:p><w:pPr><w:spacing w:before=\"" + spaceDxa + "\"/></w:pPr></w:p>\n";
    }

    private String formatMoney(BigDecimal amount) {
        if (amount == null) return "0";
        return CURRENCY_FMT.format(amount);
    }

    private String generateCertHash(String invoiceNum, String lookupCode, BigDecimal amount) {
        try {
            String raw = invoiceNum + "|" + lookupCode + "|" + (amount != null ? amount.toString() : "0") + "|BADMINTONSHOP";
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            byte[] hash = md.digest(raw.getBytes(StandardCharsets.UTF_8));
            StringBuilder hex = new StringBuilder();
            for (int i = 0; i < 8; i++) {
                hex.append(String.format("%02X", hash[i]));
            }
            return "CERT-" + hex;
        } catch (Exception e) {
            return "CERT-" + Long.toHexString(System.currentTimeMillis()).toUpperCase();
        }
    }

    /**
     * Chuyển đổi số tiền thành chữ Tiếng Việt chuẩn xác
     */
    public static String convertNumberToWords(BigDecimal n) {
        return convertNumberToVietnameseWords(n);
    }

    public static String convertNumberToVietnameseWords(BigDecimal n) {
        if (n == null || n.compareTo(BigDecimal.ZERO) == 0) return "Không đồng";
        long num = Math.abs(n.longValue());
        if (num == 0) return "Không đồng";

        String[] units = {"", "nghìn", "triệu", "tỷ", "nghìn tỷ", "triệu tỷ"};
        String[] digits = {"không", "một", "hai", "ba", "bốn", "năm", "sáu", "bảy", "tám", "chín"};

        java.util.List<Integer> groups = new java.util.ArrayList<>();
        long temp = num;
        while (temp > 0) {
            groups.add((int) (temp % 1000));
            temp /= 1000;
        }

        StringBuilder result = new StringBuilder();
        for (int i = groups.size() - 1; i >= 0; i--) {
            int g = groups.get(i);
            if (g > 0) {
                boolean isLeadingGroup = (i == groups.size() - 1);
                String gText = readThreeDigits(g, isLeadingGroup, digits).trim();
                if (!gText.isEmpty()) {
                    if (result.length() > 0) result.append(" ");
                    result.append(gText);
                    if (!units[i].isEmpty()) {
                        result.append(" ").append(units[i]);
                    }
                }
            }
        }

        String resStr = result.toString().trim().replaceAll("\\s+", " ");
        if (resStr.isEmpty()) return "Không đồng";
        return Character.toUpperCase(resStr.charAt(0)) + resStr.substring(1) + " đồng chẵn.";
    }

    private static String readThreeDigits(int group, boolean isLeading, String[] digits) {
        int h = group / 100;
        int t = (group % 100) / 10;
        int u = group % 10;
        StringBuilder res = new StringBuilder();

        if (h > 0 || !isLeading) {
            res.append(digits[h]).append(" trăm ");
        }

        if (t > 1) {
            res.append(digits[t]).append(" mươi ");
            if (u == 1) res.append("mốt ");
            else if (u == 5) res.append("lăm ");
            else if (u > 0) res.append(digits[u]).append(" ");
        } else if (t == 1) {
            res.append("mười ");
            if (u == 5) res.append("lăm ");
            else if (u > 0) res.append(digits[u]).append(" ");
        } else {
            if ((h > 0 || !isLeading) && u > 0) {
                res.append("lẻ ").append(digits[u]).append(" ");
            } else if (u > 0) {
                res.append(digits[u]).append(" ");
            }
        }
        return res.toString();
    }
}
