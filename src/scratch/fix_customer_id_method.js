const fs = require('fs');
const path = require('path');

// 1. Sửa CustomerWarrantyServlet.java
const servPath = path.join(__dirname, '../src/main/java/com/javaweb/servlet/CustomerWarrantyServlet.java');
let servCode = fs.readFileSync(servPath, 'utf8');
servCode = servCode.replace('getWarrantiesByCustomerId(', 'getWarrantiesByUserId(');
fs.writeFileSync(servPath, servCode, 'utf8');
console.log('[OK] Updated CustomerWarrantyServlet.java');

// 2. Thêm alias method trong BaoHanhSanPhamDAO.java
const daoPath = path.join(__dirname, '../src/main/java/com/javaweb/dao/BaoHanhSanPhamDAO.java');
let daoCode = fs.readFileSync(daoPath, 'utf8');
if (!daoCode.includes('getWarrantiesByCustomerId(')) {
    const target = 'public List<BaoHanhSanPham> getWarrantiesByUserId(int userId) {';
    const replacement = `public List<BaoHanhSanPham> getWarrantiesByCustomerId(int customerId) {
        return getWarrantiesByUserId(customerId);
    }

    public List<BaoHanhSanPham> getWarrantiesByUserId(int userId) {`;
    daoCode = daoCode.replace(target, replacement);
    fs.writeFileSync(daoPath, daoCode, 'utf8');
    console.log('[OK] Added getWarrantiesByCustomerId alias to BaoHanhSanPhamDAO.java');
}
