import pyodbc

conn_str = (
    "DRIVER={ODBC Driver 17 for SQL Server};"
    "SERVER=localhost,51173;"
    "DATABASE=BadmintonShopDB;"
    "Trusted_Connection=yes;"
    "TrustServerCertificate=yes;"
)

try:
    conn = pyodbc.connect(conn_str)
    cursor = conn.cursor()
    print("Connected to BadmintonShopDB successfully!")
    
    # Check DON_HANG
    cursor.execute("SELECT MaDonHang, MaNguoiDung, TongTien, TrangThaiDonHang FROM DON_HANG")
    orders = cursor.fetchall()
    print(f"Orders count: {len(orders)}")
    for o in orders:
        print(f"  Order: ID={o.MaDonHang}, User={o.MaNguoiDung}, Total={o.TongTien}, Status={o.TrangThaiDonHang}")
        
    # Check BAO_HANH_SAN_PHAM
    cursor.execute("SELECT MaBaoHanh, SerialVot, MaDonHang, MaSanPham, TenSanPham, TrangThai FROM BAO_HANH_SAN_PHAM")
    warranties = cursor.fetchall()
    print(f"\nWarranties count: {len(warranties)}")
    for w in warranties:
        print(f"  Warranty: ID={w.MaBaoHanh}, Serial={w.SerialVot}, OrderId={w.MaDonHang}, ProductId={w.MaSanPham}, Name={w.TenSanPham}, Status={w.TrangThai}")
        
    conn.close()
except Exception as e:
    print(f"Error: {e}")
