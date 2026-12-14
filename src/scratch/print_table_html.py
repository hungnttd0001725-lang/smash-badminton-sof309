import sys
sys.stdout.reconfigure(encoding='utf-8')

with open('scratch/rendered_order_invoice.html', 'r', encoding='utf-8', errors='ignore') as f:
    text = f.read()

idx_tbl = text.find('<table class="table-invoice">')
if idx_tbl != -1:
    print(text[idx_tbl:idx_tbl+2500])
