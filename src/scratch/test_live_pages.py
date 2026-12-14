import urllib.request
import urllib.parse
import http.cookiejar

cookie_jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cookie_jar))

# 1. Login as datnguyen632009@gmail.com
login_data = urllib.parse.urlencode({
    'email': 'datnguyen632009@gmail.com',
    'password': 'Datnguyen2009@'
}).encode('utf-8')

try:
    req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/login', data=login_data)
    with opener.open(req) as resp:
        print(f"POST /login -> status={resp.status}, final_url={resp.url}")
except Exception as e:
    print(f"Error during login: {e}")

# 2. Test GET /order/invoice?id=1
try:
    req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/order/invoice?id=1')
    with opener.open(req) as resp:
        html = resp.read().decode('utf-8', errors='ignore')
        print(f"\nGET /order/invoice?id=1 -> status={resp.status}, length={len(html)}")
        print(f"  Contains '2_datnguyen632009.jpg': {'2_datnguyen632009.jpg' in html}")
        print(f"  Contains '-15%': {'-15%' in html}")
        print(f"  Contains 'Không áp mã': {'Không áp mã' in html}")
        print(f"  Contains 'Tài khoản xác thực': {'Tài khoản xác thực' in html}")
        with open('scratch/rendered_order_invoice.html', 'w', encoding='utf-8') as out:
            out.write(html)
except Exception as e:
    print(f"Error GET /order/invoice?id=1: {e}")

# 3. Test GET /invoice/lookup?type=mst
try:
    req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/invoice/lookup?type=mst')
    with opener.open(req) as resp:
        html = resp.read().decode('utf-8', errors='ignore')
        print(f"\nGET /invoice/lookup?type=mst -> status={resp.status}, length={len(html)}")
        print(f"  Contains '2_datnguyen632009.jpg': {'2_datnguyen632009.jpg' in html}")
        print(f"  Contains '-15%': {'-15%' in html}")
        print(f"  Contains 'Không áp mã': {'Không áp mã' in html}")
        print(f"  Contains 'Chính chủ': {'Chính chủ' in html}")
        with open('scratch/rendered_mst_lookup.html', 'w', encoding='utf-8') as out:
            out.write(html)
except Exception as e:
    print(f"Error GET /invoice/lookup?type=mst: {e}")
