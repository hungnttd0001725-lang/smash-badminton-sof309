import re

files = [
    'src/main/webapp/views/client/order_invoice_v1.jsp',
    'src/main/webapp/views/client/order_invoice_v2.jsp',
    'src/main/webapp/views/client/invoice_lookup_v1.jsp',
    'src/main/webapp/views/client/invoice_lookup_v2.jsp'
]

for p in files:
    with open(p, 'r', encoding='utf-8') as f:
        text = f.read()

    # 1. Add <fmt:setLocale value="vi_VN" /> if not present
    if 'fmt:setLocale' not in text:
        tag = '<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>'
        if tag in text:
            text = text.replace(tag, tag + '\n<fmt:setLocale value="vi_VN" />')
            print(f"Added fmt:setLocale to {p}")
        else:
            print(f"Tag fn not found in {p}")

    # 2. In tables, change `type="number" groupingUsed="true"` to `pattern="#,##0"` for nice 1.650.000
    text = text.replace('type="number" groupingUsed="true"', 'pattern="#,##0"')

    with open(p, 'w', encoding='utf-8') as f:
        f.write(text)

print("All files updated with vi_VN locale and pattern=#,##0")

