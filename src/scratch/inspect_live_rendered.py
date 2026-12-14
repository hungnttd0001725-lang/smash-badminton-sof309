import urllib.request

req = urllib.request.Request('http://localhost:8080/badmintonshop.vn/order/invoice?id=1')
with urllib.request.urlopen(req) as resp:
    content = resp.read()
    with open('scratch/live_order_invoice.html', 'wb') as f:
        f.write(content)

with open('scratch/live_order_invoice.html', 'r', encoding='utf-8', errors='ignore') as f:
    text = f.read()

idx = text.find('Customer ID:')
print("Customer ID index:", idx)
if idx != -1:
    print(text[idx-200:idx+400])

idx_tbl = text.find('table-invoice')
print("table-invoice index:", idx_tbl)
if idx_tbl != -1:
    print(text[idx_tbl:idx_tbl+1500])

