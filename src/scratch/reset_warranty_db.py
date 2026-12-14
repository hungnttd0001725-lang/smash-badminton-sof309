import pyodbc

conn_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost,51173;"
    "DATABASE=BadmintonShopDB;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

conn = pyodbc.connect(conn_str)
cursor = conn.cursor()

# Delete all from BAO_HANH_SAN_PHAM
cursor.execute("DELETE FROM BAO_HANH_SAN_PHAM")
conn.commit()

# Reseed identity to 0 so next is 1
try:
    cursor.execute("DBCC CHECKIDENT ('BAO_HANH_SAN_PHAM', RESEED, 0)")
    conn.commit()
except Exception as e:
    print(f"Reseed: {e}")

# Insert 2 real warranties for Order 1
cursor.execute("""
    INSERT INTO BAO_HANH_SAN_PHAM (
        SerialVot, MaDonHang, MaKhachHang, MaSanPham, TenSanPham, 
        NgayKichHoat, ThoiHanThang, NgayHetHan, TrangThai, MaDinhDanhDH
    ) VALUES (
        'APAC595', 1, 2, 1, N'Apacs Z Ziggler',
        '2026-10-28 19:40:00', 12, '2027-10-23 19:40:00', 'HIEU_LUC', 'DH1_Apacs Z Ziggler'
    )
""")
cursor.execute("""
    INSERT INTO BAO_HANH_SAN_PHAM (
        SerialVot, MaDonHang, MaKhachHang, MaSanPham, TenSanPham, 
        NgayKichHoat, ThoiHanThang, NgayHetHan, TrangThai, MaDinhDanhDH
    ) VALUES (
        'APAC732', 1, 2, 1, N'Apacs Z Ziggler',
        '2026-10-28 19:40:00', 12, '2027-10-23 19:40:00', 'HIEU_LUC', 'DH1_Apacs Z Ziggler'
    )
""")
conn.commit()

cursor.execute("SELECT MaBaoHanh, SerialVot, MaDonHang, MaKhachHang, TenSanPham, TrangThai FROM BAO_HANH_SAN_PHAM")
rows = cursor.fetchall()
print("\nCurrent BAO_HANH_SAN_PHAM in DB:")
for r in rows:
    code = f"BH{r.MaBaoHanh:03d}"
    print(f"  MaBaoHanh={r.MaBaoHanh} -> Code={code} | Serial={r.SerialVot} | Order={r.MaDonHang} | Customer={r.MaKhachHang} | Name={r.TenSanPham}")

conn.close()
