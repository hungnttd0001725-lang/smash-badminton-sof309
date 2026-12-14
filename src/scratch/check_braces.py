with open('src/test/java/com/javaweb/test/DatabaseSqlSyncTest.java', 'r', encoding='utf-8') as f:
    lines = f.readlines()

depth = 0
for i, line in enumerate(lines):
    # simple parser
    clean_line = ''
    in_string = False
    in_char = False
    escaped = False
    for ch in line:
        if escaped:
            escaped = False
            continue
        if ch == '\\':
            escaped = True
            continue
        if ch == '"' and not in_char:
            in_string = not in_string
            continue
        if ch == "'" and not in_string:
            in_char = not in_char
            continue
        if not in_string and not in_char:
            clean_line += ch

    prev_depth = depth
    depth += clean_line.count('{') - clean_line.count('}')
    if clean_line.count('{') != 0 or clean_line.count('}') != 0:
        print(f"Line {i+1} (depth {prev_depth} -> {depth}): {line.strip()[:60]}")

print('Final depth:', depth)

