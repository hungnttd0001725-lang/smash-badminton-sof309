const fs = require('fs');
const path = require('path');

const filePath = path.join(__dirname, '../src/main/java/com/javaweb/model/BaoHanhSanPham.java');
let code = fs.readFileSync(filePath, 'utf8');

const target = `    public int getMaDonHang() {
        return maDonHang;
    }`;

const replacement = `    public int getMaDonHang() {
        if (maDonHang <= 0 && maDinhDanhDH != null && maDinhDanhDH.startsWith("DH")) {
            try {
                int idx = maDinhDanhDH.indexOf('_');
                if (idx > 2) {
                    return Integer.parseInt(maDinhDanhDH.substring(2, idx));
                }
            } catch (Exception ignored) {}
        }
        return maDonHang;
    }`;

if (code.includes(target)) {
    code = code.replace(target, replacement);
    fs.writeFileSync(filePath, code, 'utf8');
    console.log('[OK] Enhanced getMaDonHang() in BaoHanhSanPham.java');
} else {
    console.log('[WARN] Target getMaDonHang not found');
}
