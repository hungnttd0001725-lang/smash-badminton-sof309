import urllib.request
import urllib.parse
import http.cookiejar
import re
import os

BASE_URL = "http://localhost:8080/badmintonshop.vn"

cj = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cj))

print("=== 1. ĐĂNG NHẬP KHÁCH HÀNG ===")
login_data = urllib.parse.urlencode({
    "email": "datnguyen632009@gmail.com",
    "password": "Datnguyen2009@",
    "action": "login"
}).encode("utf-8")

req = urllib.request.Request(f"{BASE_URL}/login", data=login_data, headers={
    "Content-Type": "application/x-www-form-urlencoded",
    "User-Agent": "Mozilla/5.0"
})
resp = opener.open(req)
print(f"Login Response: {resp.status} {resp.url}")

print("\n=== 2. KIỂM TRA TRUY CẬP /invoice/lookup?type=mst (TỰ ĐỘNG GẮN MST TÀI KHOẢN) ===")
req_mst = urllib.request.Request(f"{BASE_URL}/invoice/lookup?type=mst", headers={"User-Agent": "Mozilla/5.0"})
resp_mst = opener.open(req_mst)
print(f"MST Access Response URL: {resp_mst.url}")
print(f"Status: {resp_mst.status}")
mst_html = resp_mst.read().decode("utf-8", errors="ignore")
normalized_html = " ".join(mst_html.split())

has_idor_err = "không thuộc tài khoản của bạn" in normalized_html
has_table1 = "Danh Sách Hóa Đơn Điện Tử Thuộc Mã Số Thuế: 048200000002" in normalized_html
has_table2 = "Danh Sách Đã Mua Sắm & Đóng Góp Cho Công Ty Website" in normalized_html
input_val_match = re.search(r'name="mst"[^>]*value="([^"]*)"', mst_html)
input_val = input_val_match.group(1) if input_val_match else "NOT_FOUND"

print(f"Input MST value: {input_val}")
print(f"Has IDOR error: {has_idor_err}")
print(f"Has Table 1 (Hóa đơn MST): {has_table1}")
print(f"Has Table 2 (Đóng góp mua hàng): {has_table2}")

assert not has_idor_err, "LỖI: Trang vẫn hiển thị IDOR error!"
assert has_table1, "LỖI: Bảng 1 (Hóa đơn MST) không hiển thị!"
assert has_table2, "LỖI: Bảng 2 (Đóng góp mua hàng) không hiển thị!"
assert "048200000002" in input_val, f"LỖI: Input MST không gắn đúng 048200000002 (Hiện tại: {input_val})"

print("\n=== 3. KIỂM TRA ĐỒNG BỘ PROFILE VÀO Database/database.sql ===")
# Lấy CSRF token từ trang profile
req_prof = urllib.request.Request(f"{BASE_URL}/profile/datnguyen632009", headers={"User-Agent": "Mozilla/5.0"})
resp_prof = opener.open(req_prof)
prof_html = resp_prof.read().decode("utf-8", errors="ignore")
csrf_match = re.search(r'name="csrfToken"[^>]*value="([^"]*)"', prof_html)
csrf_token = csrf_match.group(1) if csrf_match else ""

print(f"CSRF Token: {csrf_token}")

# Gửi cập nhật profile thực tế
update_data = urllib.parse.urlencode({
    "action": "updateProfile",
    "csrfToken": csrf_token,
    "fullName": "Nguyễn Tiến Đạt (Khách Hàng)",
    "phone": "0914340309",
    "cccd": "048200000002",
    "maSoThue": "048200000002",
    "dob": "2000-08-20",
    "address": "498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng"
}).encode("utf-8")

req_update = urllib.request.Request(f"{BASE_URL}/profile/datnguyen632009", data=update_data, headers={
    "Content-Type": "application/x-www-form-urlencoded",
    "User-Agent": "Mozilla/5.0"
})
resp_update = opener.open(req_update)
print(f"Update Profile Response Status: {resp_update.status}")

# Kiểm tra file Database/database.sql
sql_path = "Database/database.sql"
assert os.path.exists(sql_path), "File Database/database.sql không tồn tại!"
with open(sql_path, "r", encoding="utf-8") as f:
    sql_content = f.read()

assert "048200000002" in sql_content, "LỖI: database.sql chưa được cập nhật CCCD/MST mới!"
assert "datnguyen632009@gmail.com" in sql_content, "LỖI: database.sql thiếu thông tin user!"
assert "[SYNC_PROFILE_USER_DATNGUYEN632009@GMAIL.COM_START]" in sql_content, "LỖI: database.sql thiếu khối sync!"

print("File Database/database.sql đã đồng bộ thành công 100%!")
print("\n>>> TẤT CẢ CÁC KIỂM THỬ THỰC TẾ TRÊN TOMCAT ĐỀU ĐẠT 100% HOÀN HẢO! <<<")
