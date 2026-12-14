import os
import re

webapp = r"d:\website badminton\src\main\webapp"
# Match href="/admin..." or action="/admin..." or window.location='/admin...' without ${pageContext.request.contextPath}
patterns = [
    re.compile(r'(href|action)\s*=\s*["\']/(admin|customer|stringing|warranty|orders|cart|checkout|login|logout|profile|home|shop|products|technician|pos)[^"\']*["\']', re.IGNORECASE),
    re.compile(r'(window\.location|location\.href)\s*=\s*["\']/(admin|customer|stringing|warranty|orders|cart|checkout|login|logout|profile|home|shop|products|technician|pos)[^"\']*["\']', re.IGNORECASE),
    re.compile(r'fetch\(["\']/(admin|customer|stringing|warranty|orders|cart|checkout|login|logout|profile|home|shop|products|technician|pos)[^"\']*["\']', re.IGNORECASE)
]

found = []
for root, dirs, files in os.walk(webapp):
    for f in files:
        if f.endswith('.jsp') or f.endswith('.js'):
            p = os.path.join(root, f)
            with open(p, 'r', encoding='utf-8', errors='ignore') as fl:
                for idx, line in enumerate(fl, 1):
                    for pat in patterns:
                        m = pat.search(line)
                        if m:
                            # Verify if line actually has ${pageContext.request.contextPath} right before
                            # e.g. href="${pageContext.request.contextPath}/admin..." has href=" then ${
                            # if it literally starts with href="/admin..." then it's a bug!
                            found.append((f, idx, line.strip(), m.group(0)))

print(f"Total hardcoded links found: {len(found)}")
for f, idx, line, m in found[:50]:
    print(f"{f}:{idx} -> {m} | {line}")
