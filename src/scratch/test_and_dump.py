import sys
import urllib.request
import urllib.parse
import http.cookiejar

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
    print(f"POST /login -> status={resp.status}, final_url={resp.url}")

# 2. Test GET /order/invoice?id=1
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/order/invoice?id=1')
with opener.open(req) as resp:
    html = resp.read().decode('utf-8', errors='ignore')
    with open('scratch/rendered_order_invoice.html', 'w', encoding='utf-8') as out:
        out.write(html)
    print(f"\nGET /order/invoice?id=1 -> status={resp.status}, length={len(html)}")
    print(f"  Contains '2_datnguyen632009.jpg': {'2_datnguyen632009.jpg' in html}")
    print(f"  Contains '-15%': {'-15%' in html}")
    print(f"  Contains 'Không áp mã': {'Không áp mã' in html}")
    print(f"  Contains 'Tài khoản xác thực': {'Tài khoản xác thực' in html}")

idx_av = html.find('2_datnguyen632009.jpg')
if idx_av != -1:
    print("\n--- AVATAR & BADGE HTML ---")
    print(html[idx_av-120:idx_av+450])

idx_tbl = html.find('table-invoice')
if idx_tbl != -1:
    print("\n--- TABLE HTML ---")
    print(html[idx_tbl:idx_tbl+1800])

