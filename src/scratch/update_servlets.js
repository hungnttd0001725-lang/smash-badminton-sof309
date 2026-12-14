const fs = require('fs');
const path = require('path');

// 1. Update CheckoutServlet.java
const checkoutPath = path.join(__dirname, '../src/main/java/com/javaweb/servlet/CheckoutServlet.java');
let checkoutCode = fs.readFileSync(checkoutPath, 'utf8');

const targetCheck = 'boolean success = orderDAO.placeOrder(order, orderDetails, payment, maGiamGia);';
const warrantyCall = `boolean success = orderDAO.placeOrder(order, orderDetails, payment, maGiamGia);

        if (success) {
            // Tự động cấp mã bảo hành điện tử Serial Laser cho từng sản phẩm vợt trong đơn hàng
            try {
                com.javaweb.dao.BaoHanhSanPhamDAO warrantyDAO = new com.javaweb.dao.BaoHanhSanPhamDAO();
                warrantyDAO.generateWarrantiesForOrder(order.getMaDonHang(), user.getMaNguoiDung());
            } catch (Exception ew) {
                LOGGER.log(Level.WARNING, "Lỗi cấp mã bảo hành điện tử laser: " + ew.getMessage(), ew);
            }`;

if (!checkoutCode.includes('warrantyDAO.generateWarrantiesForOrder')) {
    checkoutCode = checkoutCode.replace(/if\s*\(\s*success\s*\)\s*\{/, `// Tự động cấp mã bảo hành điện tử Serial Laser cho từng sản phẩm vợt trong đơn hàng
        if (success) {
            try {
                com.javaweb.dao.BaoHanhSanPhamDAO warrantyDAO = new com.javaweb.dao.BaoHanhSanPhamDAO();
                warrantyDAO.generateWarrantiesForOrder(order.getMaDonHang(), user.getMaNguoiDung());
            } catch (Exception ew) {
                LOGGER.log(Level.WARNING, "Lỗi cấp mã bảo hành điện tử laser: " + ew.getMessage(), ew);
            }`);
    fs.writeFileSync(checkoutPath, checkoutCode, 'utf8');
    console.log('[OK] CheckoutServlet.java updated successfully.');
} else {
    console.log('[INFO] CheckoutServlet.java already contains warranty generation.');
}

// 2. Update UserOrderDetailServlet.java
const orderDetailPath = path.join(__dirname, '../src/main/java/com/javaweb/servlet/UserOrderDetailServlet.java');
let orderDetailCode = fs.readFileSync(orderDetailPath, 'utf8');

if (!orderDetailCode.includes('orderWarranties')) {
    const targetSnippet = 'request.setAttribute("payment", payment);';
    const replaceSnippet = `request.setAttribute("payment", payment);
            
            // Tự động bảo đảm và cung cấp mã Serial Laser cho các sản phẩm vợt trong đơn hàng
            try {
                com.javaweb.dao.BaoHanhSanPhamDAO warrantyDAO = new com.javaweb.dao.BaoHanhSanPhamDAO();
                List<com.javaweb.model.BaoHanhSanPham> orderWarranties = warrantyDAO.ensureWarrantiesForOrder(orderId, order.getMaNguoiDung());
                request.setAttribute("orderWarranties", orderWarranties);
            } catch (Exception ew) {
                // Ignore warranty fetch errors gracefully
            }`;
    orderDetailCode = orderDetailCode.replace(targetSnippet, replaceSnippet);
    fs.writeFileSync(orderDetailPath, orderDetailCode, 'utf8');
    console.log('[OK] UserOrderDetailServlet.java updated successfully.');
} else {
    console.log('[INFO] UserOrderDetailServlet.java already contains orderWarranties.');
}
