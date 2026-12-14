for path in ['src/main/webapp/views/client/debt_v1.jsp', 'src/main/webapp/views/client/debt_v2.jsp']:
    with open(path, 'r', encoding='utf-8') as f:
        c = f.read()
    
    stray = '                </c:if>\n                                                            </c:when>'
    stray_crlf = '                </c:if>\r\n                                                            </c:when>'
    replacement = '                                                            </c:when>'
    
    if stray in c:
        c = c.replace(stray, replacement)
        print(f"Removed stray from {path} (LF)")
    elif stray_crlf in c:
        c = c.replace(stray_crlf, replacement)
        print(f"Removed stray from {path} (CRLF)")
    else:
        print(f"Stray not found in {path}")
        
    with open(path, 'w', encoding='utf-8') as f:
        f.write(c)

