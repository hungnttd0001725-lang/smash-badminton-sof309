import sys
import urllib.request
import urllib.parse
import http.cookiejar
from http.client import IncompleteRead

sys.stdout.reconfigure(encoding='utf-8')

cookie_jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cookie_jar))

# Login
login_data = urllib.parse.urlencode({
    'email': 'datnguyen632009@gmail.com',
    'password': 'Datnguyen2009@'
}).encode('utf-8')
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/login', data=login_data)
with opener.open(req) as resp:
    pass

# Test MST Lookup
req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/invoice/lookup?type=mst')
html = ""
try:
    with opener.open(req) as resp:
        html = resp.read().decode('utf-8', errors='ignore')
except IncompleteRead as e:
    html = e.partial.decode('utf-8', errors='ignore')

print(f"MST Lookup Render Results (Length: {len(html)}):")
print("  Contains '2_datnguyen632009.jpg':", '2_datnguyen632009.jpg' in html)
print("  Contains '-15%':", '-15%' in html)
print("  Contains 'Không áp mã':", 'Không áp mã' in html)
print("  Contains '1.650.000':", '1.650.000' in html)

idx_c1 = html.find('2_datnguyen632009.jpg')
print("Avatar index in MST:", idx_c1)
if idx_c1 != -1:
    print("\n--- AVATAR IN MST CLUSTER ---")
    print(html[idx_c1-80:idx_c1+350])
