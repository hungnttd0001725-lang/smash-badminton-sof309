with open('scratch/rendered_order_invoice.html', 'r', encoding='utf-8', errors='ignore') as f:
    text = f.read()

idx_av = text.find('2_datnguyen632009.jpg')
print("Avatar render snippet:")
if idx_av != -1:
    print(text[idx_av-100:idx_av+300])

idx_tbl = text.find('table-invoice')
print("\nTable render snippet:")
if idx_tbl != -1:
    print(text[idx_tbl:idx_tbl+1200])

