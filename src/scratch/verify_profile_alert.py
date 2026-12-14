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

# 2. Get /profile/datnguyen632009
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/profile/datnguyen632009')
with opener.open(req) as resp:
    html = resp.read().decode('utf-8', errors='ignore')
    print(f"GET /profile/datnguyen632009 -> status={resp.status}, length={len(html)}")
    print("  Contains 'không có quyền truy cập khu vực Quản trị Admin':", 'không có quyền truy cập khu vực Quản trị Admin' in html)
    print("  Contains 'Quản trị Admin':", 'Quản trị Admin' in html)
    print("  Contains 'alert-danger':", 'alert-danger' in html)

