with open('src/main/webapp/views/client/invoice_lookup_v1.jsp', 'r', encoding='utf-8') as f:
    text = f.read()

idx = text.find('lookCustAvatar')
start = text.rfind('<div class="d-flex align-items-center', 0, idx)
end = text.find('</div>', idx)
end = text.find('</div>', end + 6)
with open('scratch/v1_single_cust_avatar_exact.txt', 'w', encoding='utf-8') as out:
    out.write(text[start:end+6])
print("Exported exact block")

