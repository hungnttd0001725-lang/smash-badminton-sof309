from test_mst_render import html

idx_t1 = html.find('1. Danh Sách Hóa Đơn Điện Tử Thuộc Mã Số Thuế')
if idx_t1 != -1:
    print("--- TABLE 1 IN MST ---")
    print(html[idx_t1:idx_t1+1500])

idx_t2 = html.find('2. Danh Sách Đã Mua Sắm & Đóng Góp Cho')
if idx_t2 != -1:
    print("\n--- TABLE 2 IN MST ---")
    print(html[idx_t2:idx_t2+1500])

