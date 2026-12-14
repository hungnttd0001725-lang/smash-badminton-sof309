import urllib.request
import urllib.parse
import http.cookiejar

cookie_jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cookie_jar))

login_data = urllib.parse.urlencode({
    'email': 'datnguyen632009@gmail.com',
    'password': 'Datnguyen2009@'
}).encode('utf-8')

req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/login', data=login_data)
opener.open(req)

try:
    req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/customer/debt')
    with opener.open(req) as resp:
        print("Success:", resp.status)
except urllib.error.HTTPError as e:
    body = e.read().decode('utf-8', errors='ignore')
    with open('scratch/debt_500_err.html', 'w', encoding='utf-8') as out:
        out.write(body)
    print("Written to scratch/debt_500_err.html")
