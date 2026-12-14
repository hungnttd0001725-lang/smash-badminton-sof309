from test_mst_render import html

idx1 = 0
count = 0
while True:
    idx = html.find('SMASH', idx1)
    if idx == -1:
        break
    count += 1
    print(f"SMASH #{count} at index {idx}")
    print(html[idx-100:idx+200])
    print("-" * 50)
    idx1 = idx + 5

