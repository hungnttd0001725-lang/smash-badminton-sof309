import { test, describe } from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs';
import path from 'node:path';

describe('BadmintonShopDB Single Unified database.sql Test Suite', () => {
  const dbPath = path.resolve('Database/database.sql');
  const update100Path = path.resolve('Database/update_100_products_combat_desc.sql');

  test('TC01: Single Unified SQL File on Disk (Merged into database.sql)', () => {
    assert.ok(fs.existsSync(dbPath), 'database.sql must exist as the single source of truth');
    assert.equal(fs.existsSync(update100Path), false, 'update_100_products_combat_desc.sql must be fully merged into database.sql and removed');
    
    const dbStats = fs.statSync(dbPath);
    assert.ok(dbStats.size > 120000, 'database.sql must contain full schemas and all 100 merged products (> 120KB)');
  });

  test('TC02: Database initialization & USE statement with GO delimiters', () => {
    const content = fs.readFileSync(dbPath, 'utf8');
    assert.match(content, /CREATE\s+DATABASE\s+BadmintonShopDB;[\s\r\n]*END;[\s\r\n]*GO/i);
    assert.match(content, /USE\s+BadmintonShopDB;[\s\r\n]*GO/i);
  });

  test('TC03: Complete 33 Table Schemas in reverse drop and creation sequence', () => {
    const content = fs.readFileSync(dbPath, 'utf8');
    const expectedTables = [
      'NGUOI_DUNG', 'DANH_MUC', 'SAN_PHAM', 'HINH_ANH_SAN_PHAM', 'MA_GIAM_GIA',
      'GIO_HANG', 'CHI_TIET_GIO_HANG', 'DON_HANG', 'CHI_TIET_DON_HANG', 'THANH_TOAN',
      'DANH_GIA', 'BANNER', 'LIEN_HE', 'TIN_TUC', 'SAN_PHAM_YEU_THICH',
      'LOG_HE_THONG', 'THONG_BAO', 'PASSWORD_RESET_TOKEN', 'HOA_DON', 'HOA_DON_CHI_TIET',
      'BAO_HANH_SAN_PHAM', 'SYSTEM_CONFIG', 'DICH_VU_DAN_CUOC', 'CA_LAM_VIEC', 'NHA_CUNG_CAP',
      'PHIEU_NHAP_KHO', 'CHI_TIET_PHIEU_NHAP', 'TIN_NHAN_ADMIN', 'ADMIN_REACT_PREFERENCES',
      'ADMIN_REACT_QUICK_ACTIONS', 'ADMIN_REACT_AUDIT_LOG', 'ADMIN_REACT_DASHBOARD_WIDGET',
      'NGUOI_DUNG_PROFILE'
    ];

    expectedTables.forEach(table => {
      const dropPattern = new RegExp(`IF OBJECT_ID\\('${table}', 'U'\\) IS NOT NULL DROP TABLE ${table};[\\s\\r\\n]*GO`, 'i');
      assert.match(content, dropPattern, `Safe drop missing for table: ${table}`);

      const createPattern = new RegExp(`CREATE\\s+TABLE\\s+${table}\\s*\\([\\s\\S]*?\\n\\);[\\s\\r\\n]*GO`, 'i');
      assert.match(content, createPattern, `Creation schema or GO missing for table: ${table}`);
    });

    assert.match(content, /CREATE\s+TABLE\s+SAN_PHAM\s*\([\s\S]*?DacTinhThucChien\s+NVARCHAR\(MAX\)[\s\S]*?\n\);/i);
  });

  test('TC04: Complete 22 High-Performance Indexes with GO delimiters', () => {
    const content = fs.readFileSync(dbPath, 'utf8');
    const expectedIndexes = [
      'IX_NGUOI_DUNG_Username', 'IX_NGUOI_DUNG_Email', 'IX_SAN_PHAM_MaDanhMuc',
      'IX_SAN_PHAM_TenSanPham', 'IX_SAN_PHAM_ThuongHieu', 'IX_SAN_PHAM_Gia',
      'IX_DON_HANG_MaNguoiDung', 'IX_DON_HANG_NgayDat', 'IX_DON_HANG_TrangThai',
      'IX_DANH_GIA_MaSanPham', 'IX_THANH_TOAN_MaDonHang', 'IX_THONG_BAO_MaNguoiDung',
      'IX_PASSWORD_RESET_TOKEN_Hash', 'IX_HOA_DON_MaTraCuu', 'IX_HOA_DON_SoHoaDon',
      'IX_HOA_DON_MaDonHang', 'IX_HOA_DON_MaNguoiDung', 'IX_HOA_DON_CHI_TIET_MaHoaDon',
      'IX_TIN_NHAN_MaLienHe', 'IX_TIN_NHAN_NgayGui', 'IX_PROFILE_MaNguoiDung', 'IX_PROFILE_Username'
    ];

    expectedIndexes.forEach(idx => {
      const pattern = new RegExp(`INDEX\\s+${idx}[\\s\\S]*?;[\\s\\r\\n]*GO`, 'i');
      assert.match(content, pattern, `Index definition or GO delimiter missing for: ${idx}`);
    });
  });

  test('TC05: Triggers, Views, and Stored Procedures integrity and column alignment', () => {
    const content = fs.readFileSync(dbPath, 'utf8');
    
    // Triggers aligned with LOG_HE_THONG(HanhDong, BangTacDong)
    assert.match(content, /TRIGGER\s+TRG_SAN_PHAM_AUDIT[\s\S]*?INSERT\s+INTO\s+LOG_HE_THONG\s*\(HanhDong,\s*BangTacDong\)[\s\S]*?END;[\s\r\n]*GO/i);
    assert.match(content, /TRIGGER\s+TRG_DON_HANG_STATUS[\s\S]*?INSERT\s+INTO\s+LOG_HE_THONG\s*\(HanhDong,\s*BangTacDong\)[\s\S]*?END;[\s\r\n]*GO/i);

    // Views aligned with CHI_TIET_DON_HANG(GiaBan)
    assert.match(content, /VIEW\s+V_THONG_KE_TONG_QUAN[\s\S]*?;[\s\r\n]*GO/i);
    assert.match(content, /VIEW\s+V_SAN_PHAM_BAN_CHAY[\s\S]*?ct\.GiaBan[\s\S]*?;[\s\r\n]*GO/i);
    assert.equal(content.includes('ct.DonGia'), false, 'ct.DonGia must not be present');
    assert.equal(content.includes('LoaiLog'), false, 'LoaiLog must not be present');

    // Stored Procedures
    assert.match(content, /PROCEDURE\s+SP_THONG_KE_DOANH_THU[\s\S]*?END;[\s\r\n]*GO/i);
    assert.match(content, /PROCEDURE\s+SP_DOANH_THU_THEO_THANG[\s\S]*?END;[\s\r\n]*GO/i);
  });

  test('TC06: 100% Original Seed Data preservation (Zero extra dummy rows added)', () => {
    const content = fs.readFileSync(dbPath, 'utf8');

    // 2 Users
    const userMatch = content.match(/INSERT\s+INTO\s+NGUOI_DUNG[\s\S]*?;[\s\r\n]*GO/i);
    assert.ok(userMatch && userMatch[0].includes('admin@badminton.com') && userMatch[0].includes('datnguyen632009@gmail.com'));
    assert.equal((userMatch[0].match(/\(\s*N'/g) || []).length, 2, 'Exactly 2 users must be inserted');

    // 5 Categories
    const catMatch = content.match(/INSERT\s+INTO\s+DANH_MUC[\s\S]*?;[\s\r\n]*GO/i);
    assert.equal((catMatch[0].match(/\(\s*N'/g) || []).length, 5, 'Exactly 5 categories must be inserted');

    // 6 Configs
    const configMatch = content.match(/INSERT\s+INTO\s+SYSTEM_CONFIG[\s\S]*?;[\s\r\n]*GO/i);
    assert.equal((configMatch[0].match(/\(\s*'/g) || []).length, 6, 'Exactly 6 system configs must be inserted');

    // 2 Warranties
    const warrantyMatch = content.match(/INSERT\s+INTO\s+BAO_HANH_SAN_PHAM[\s\S]*?;[\s\r\n]*GO/i);
    assert.equal((warrantyMatch[0].match(/\(\s*'/g) || []).length, 2, 'Exactly 2 warranties must be inserted');
  });

  test('TC07: 100 Products directly populated with Combat Descriptions on INSERT', () => {
    const content = fs.readFileSync(dbPath, 'utf8');

    // Verify INSERT INTO SAN_PHAM includes DacTinhThucChien column
    assert.match(content, /INSERT\s+INTO\s+SAN_PHAM\s*\([\s\S]*?DacTinhThucChien\s*\)\s*VALUES/i);

    // Verify 100 products inserted
    const prodMatch = content.match(/SET\s+IDENTITY_INSERT\s+SAN_PHAM\s+ON;([\s\S]*?)SET\s+IDENTITY_INSERT\s+SAN_PHAM\s+OFF;[\s\r\n]*GO/i);
    assert.ok(prodMatch, 'SAN_PHAM identity insert block must exist');

    const productRows = [...prodMatch[1].matchAll(/\(\s*(\d+)\s*,\s*(\d+)\s*,\s*N'([^']+)'/g)];
    assert.equal(productRows.length, 100, 'Exactly 100 products must be inserted');

    // Verify sample product has combat characteristics
    assert.match(prodMatch[1], /Apacs Z Ziggler[\s\S]*?Khung vợt vát cạnh Compact Quad Voltaic/i);
    assert.match(prodMatch[1], /Yonex Astrox 100\s*ZZ[\s\S]*?Hyper Slim Shaft/i);
  });

  test('TC08: Clean structure and GO delimiters for each command block', () => {
    const content = fs.readFileSync(dbPath, 'utf8');
    const goCount = (content.match(/^GO\s*$/gmi) || []).length;
    
    // We expect GO for: Init (2) + Safe Drops (33) + Tables (33) + Indexes (22) + Triggers (2) + Views (2) + Procedures (2) + Inserts (5) + Checks (5) = 106 GOs
    assert.ok(goCount >= 100, `Expected at least 100 GO delimiters for granular batches, found ${goCount}`);
  });
});
