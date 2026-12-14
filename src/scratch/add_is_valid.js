const fs = require('fs');
const path = require('path');

const filePath = path.join(__dirname, '../src/main/java/com/javaweb/model/BaoHanhSanPham.java');
let code = fs.readFileSync(filePath, 'utf8');

const target = 'public boolean isExpired() {';
const replacement = `public boolean isValid() {
        return STATUS_ACTIVE.equalsIgnoreCase(trangThai) && !isExpired();
    }

    public boolean isExpired() {`;

if (!code.includes('public boolean isValid()')) {
    code = code.replace(target, replacement);
    fs.writeFileSync(filePath, code, 'utf8');
    console.log('[OK] Added isValid() to BaoHanhSanPham.java');
} else {
    console.log('[INFO] isValid() already exists.');
}
