with open("scratch/live_mst_dump.html", "r", encoding="utf-8") as f:
    html = f.read()

import re
matches = re.findall(r'(Danh Sách[^<]+)', html)
for m in matches:
    print("Match:", m)
