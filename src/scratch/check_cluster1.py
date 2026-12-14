import sys
with open('scratch/test_mst_render.py', 'r', encoding='utf-8') as f:
    pass

from test_mst_render import html

idx_hs = html.find('1. Hồ Sơ Khách Hàng')
print("Hồ sơ khách hàng index:", idx_hs)
if idx_hs != -1:
    print(html[idx_hs:idx_hs+1200])

