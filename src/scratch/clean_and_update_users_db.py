import pyodbc
import sys

sys.stdout.reconfigure(encoding='utf-8')

conn_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost,51173;"
    "DATABASE=BadmintonShopDB;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

conn = pyodbc.connect(conn_str)
cursor = conn.cursor()

print("1. Cleaning all users other than ID 1 and ID 2...")
# Clean child tables first
clean_queries = [
    "DELETE FROM BAO_HANH_SAN_PHAM WHERE MaKhachHang NOT IN (1, 2)",
    "DELETE FROM DICH_VU_DAN_CUOC WHERE MaKhachHang NOT IN (1, 2)",
    "DELETE FROM TIN_NHAN_ADMIN WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM LIEN_HE WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM CHI_TIET_DON_HANG WHERE MaDonHang IN (SELECT MaDonHang FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2))",
    "DELETE FROM HOA_DON_CHI_TIET WHERE MaHoaDon IN (SELECT MaHoaDon FROM HOA_DON WHERE MaDonHang IN (SELECT MaDonHang FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2)))",
    "DELETE FROM HOA_DON WHERE MaDonHang IN (SELECT MaDonHang FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2))",
    "DELETE FROM THANH_TOAN WHERE MaDonHang IN (SELECT MaDonHang FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2))",
    "DELETE FROM DON_HANG WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM CHI_TIET_GIO_HANG WHERE MaGioHang IN (SELECT MaGioHang FROM GIO_HANG WHERE MaNguoiDung NOT IN (1, 2))",
    "DELETE FROM GIO_HANG WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM DANH_GIA WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM SAN_PHAM_YEU_THICH WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM THONG_BAO WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM LOG_HE_THONG WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM PASSWORD_RESET_TOKEN WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM NGUOI_DUNG_PROFILE WHERE MaNguoiDung NOT IN (1, 2)",
    "DELETE FROM NGUOI_DUNG WHERE MaNguoiDung NOT IN (1, 2)"
]

for q in clean_queries:
    try:
        cursor.execute(q)
        conn.commit()
    except Exception as e:
        print(f"Warning on '{q[:40]}': {e}")

print("2. Updating User 1 (Admin Master)...")
cursor.execute("""
    UPDATE NGUOI_DUNG SET 
        HoTen = N'Quản Trị Viên (Admin Master)',
        Email = 'admin@badminton.com',
        VaiTro = 'Admin',
        TrangThai = 'Active'
    WHERE MaNguoiDung = 1
""")
conn.commit()

print("3. Updating User 2 (Nguyễn Tiến Đạt - Customer, CCCD 048209002281, MST 048209002281)...")
cursor.execute("""
    UPDATE NGUOI_DUNG SET 
        HoTen = N'Nguyễn Tiến Đạt',
        Email = 'datnguyen632009@gmail.com',
        CCCD = '048209002281',
        MaSoThue = '048209002281',
        VaiTro = 'Customer',
        TrangThai = 'Active',
        SoDienThoai = '0914340309',
        DiaChi = N'498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng'
    WHERE MaNguoiDung = 2
""")
conn.commit()

# Also update BAO_HANH_SAN_PHAM or other tables if they stored the name
try:
    cursor.execute("""
        UPDATE BAO_HANH_SAN_PHAM SET 
            TenSanPham = N'Apacs Z Ziggler'
        WHERE MaKhachHang = 2
    """)
    conn.commit()
except Exception as e:
    print(f"Bao hanh update warning: {e}")

# Verify remaining users
cursor.execute("SELECT MaNguoiDung, HoTen, Email, CCCD, MaSoThue, VaiTro, TrangThai FROM NGUOI_DUNG ORDER BY MaNguoiDung")
users = cursor.fetchall()
print("\n--- FINAL USERS IN DATABASE ---")
for u in users:
    print(f"ID #{u.MaNguoiDung} | Tên: '{u.HoTen}' | Email: {u.Email} | CCCD: {u.CCCD} | MST: {u.MaSoThue} | VaiTro: {u.VaiTro} | TrangThai: {u.TrangThai}")

conn.close()
print("\nDatabase cleaned and updated successfully!")

