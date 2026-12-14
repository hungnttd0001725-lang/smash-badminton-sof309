import re

for path in ['src/main/webapp/views/client/order_invoice_v1.jsp', 'src/main/webapp/views/client/order_invoice_v2.jsp']:
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()
    new_content, c = re.subn(r'SP\$\{String\.format\("%03d",\s*item\.maSanPham\)\}', r'${fn:escapeXml(item.maSanPhamSnapshot)}', content)
    with open(path, 'w', encoding='utf-8', newline='') as f:
        f.write(new_content)
    print(f'{path} replaced: {c}')

