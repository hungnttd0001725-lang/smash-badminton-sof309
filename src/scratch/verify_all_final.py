import sys
import urllib.request
import urllib.parse
import http.cookiejar
import re

sys.stdout.reconfigure(encoding='utf-8')

cookie_jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cookie_jar))

# 1. Login as datnguyen632009@gmail.com
login_data = urllib.parse.urlencode({
    'email': 'datnguyen632009@gmail.com',
    'password': 'Datnguyen2009@'
}).encode('utf-8')

req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/login', data=login_data)
with opener.open(req) as resp:
    print(f"POST /login -> status={resp.status}")

# 2. Check /order/invoice?id=1
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/order/invoice?id=1')
with opener.open(req) as resp:
    html_invoice = resp.read().decode('utf-8', errors='ignore')
    print(f"\nGET /order/invoice?id=1 -> status={resp.status}")
    has_khong_ap_ma = 'Không áp mã' in html_invoice
    print(f"  Contains 'Không áp mã': {has_khong_ap_ma}")
    
    # Check if price 1.650.000 appears twice in the same row
    m = re.search(r'1\.650\.000.*?1\.650\.000', html_invoice, re.DOTALL)
    print(f"  Duplicate price repeated in adjacent cells: {m is not None}")

# 3. Check /customer/debt
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/customer/debt')
with opener.open(req) as resp:
    html_debt = resp.read().decode('utf-8', errors='ignore')
    print(f"\nGET /customer/debt -> status={resp.status}")
    print(f"  Contains 'Đã Tất Toán Sạch Nợ 100%': {'Đã Tất Toán Sạch Nợ 100%' in html_debt}")
    print(f"  Contains 'Số dư nợ hiện tại: 0 đồng': {'Số dư nợ hiện tại: 0 đồng' in html_debt}")
    print(f"  Contains 'Xem Lịch Sử': {'Xem Lịch Sử' in html_debt}")

# 4. Check /admin/warranty
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/admin/warranty')
with opener.open(req) as resp:
    html_warranty = resp.read().decode('utf-8', errors='ignore')
    print(f"\nGET /admin/warranty -> status={resp.status}")
    print(f"  Contains 'BH001': {'BH001' in html_warranty}")
    print(f"  Contains 'BH002': {'BH002' in html_warranty}")
    print(f"  Contains 'Xem Bảo Hành': {'Xem Bảo Hành' in html_warranty}")
    print(f"  Contains dummy '#DH99901': {'#DH99901' in html_warranty}")
    print(f"  Contains dummy '#DH99902': {'#DH99902' in html_warranty}")
    print(f"  Contains dummy '#DH8801': {'#DH8801' in html_warranty}")

print("\n--- ALL VERIFICATIONS COMPLETE ---")

