import os
import re

views_dir = 'src/main/webapp/views'
issues = []

for root, dirs, files in os.walk(views_dir):
    for f in files:
        if f.endswith('.jsp'):
            p = os.path.join(root, f)
            with open(p, 'r', encoding='utf-8', errors='ignore') as fp:
                content = fp.read()
            
            # Check unclosed tags (excluding self closing or standard exceptions)
            tags_to_check = ['table', 'form', 'main']
            for tag in tags_to_check:
                opens = len(re.findall(r'<' + tag + r'(\s+[^>]*)?>', content, re.IGNORECASE))
                closes = len(re.findall(r'</' + tag + r'>', content, re.IGNORECASE))
                if opens != closes:
                    issues.append(f'{p}: mismatch in <{tag}> open={opens}, close={closes}')
            
            # Check script tags
            script_opens = len(re.findall(r'<script(\s+[^>]*)?>', content, re.IGNORECASE))
            script_closes = len(re.findall(r'</script>', content, re.IGNORECASE))
            if script_opens != script_closes:
                issues.append(f'{p}: mismatch in <script> open={script_opens}, close={script_closes}')

            # Check jsp:include
            includes = re.findall(r'<jsp:include\s+page=["\']([^"\']+)["\']', content)
            for inc in includes:
                inc_clean = inc.split('?')[0]
                inc_path = os.path.join('src/main/webapp', inc_clean.lstrip('/'))
                if not os.path.exists(inc_path):
                    issues.append(f'{p}: missing include {inc_clean}')

            # Check for unclosed div in admin views
            if 'admin' in p:
                div_opens = len(re.findall(r'<div\b', content, re.IGNORECASE))
                div_closes = len(re.findall(r'</div>', content, re.IGNORECASE))
                if abs(div_opens - div_closes) > 1: # allow header/footer partial divs if any
                    issues.append(f'{p}: large div mismatch open={div_opens}, close={div_closes}')

print(f'Total issues found: {len(issues)}')
for issue in issues:
    print('-', issue)
