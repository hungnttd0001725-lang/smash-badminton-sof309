import urllib.request
import urllib.parse
import http.cookiejar
import sys

sys.stdout.reconfigure(encoding='utf-8')

cookie_jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cookie_jar))

login_data = urllib.parse.urlencode({
    'email': 'datnguyen632009@gmail.com',
    'password': 'Datnguyen2009@'
}).encode('utf-8')

print("1. Logging in...")
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/login', data=login_data)
with opener.open(req, timeout=10) as resp:
    print(f"Login OK: status={resp.status}")

print("2. Fetching /customer/debt...")
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/customer/debt')
try:
    with opener.open(req, timeout=10) as resp:
        html = resp.read().decode('utf-8', errors='ignore')
        print(f"Debt OK: status={resp.status}, length={len(html)}")
        print(f"Contains 'Đã Tất Toán Sạch Nợ 100%': {'Đã Tất Toán Sạch Nợ 100%' in html}")
        print(f"Contains 'Số dư nợ hiện tại: 0 đồng': {'Số dư nợ hiện tại: 0 đồng' in html}")
        print(f"Contains 'Xem Lịch Sử': {'Xem Lịch Sử' in html}")
except Exception as e:
    print(f"Debt Error: {e}")

print("3. Fetching /admin/warranty...")
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/admin/warranty')
try:
    with opener.open(req, timeout=10) as resp:
        html = resp.read().decode('utf-8', errors='ignore')
        print(f"Warranty OK: status={resp.status}, length={len(html)}")
        print(f"Contains 'BH001': {'BH001' in html}")
        print(f"Contains 'BH002': {'BH002' in html}")
        print(f"Contains 'Xem Bảo Hành': {'Xem Bảo Hành' in html}")
        print(f"Contains '#DH99901': {'#DH99901' in html}")
        print(f"Contains '#DH99902': {'#DH99902' in html}")
except Exception as e:
    print(f"Warranty Error: {e}")

