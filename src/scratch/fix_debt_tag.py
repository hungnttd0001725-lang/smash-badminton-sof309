for path in ['src/main/webapp/views/client/debt_v1.jsp', 'src/main/webapp/views/client/debt_v2.jsp']:
    with open(path, 'r', encoding='utf-8') as f:
        c = f.read()
    
    # Fix unclosed <c:if test="${debtCount > 0}">
    # Find the pattern around line 680
    old_str = '                    </c:if>\n                </div>\n\n                <!-- DEBT LIST SECTION -->'
    old_str_crlf = '                    </c:if>\r\n                </div>\r\n\r\n                <!-- DEBT LIST SECTION -->'
    
    new_str = '                    </c:if>\n                </div>\n                </c:if>\n\n                <!-- DEBT LIST SECTION -->'
    new_str_crlf = '                    </c:if>\r\n                </div>\r\n                </c:if>\r\n\r\n                <!-- DEBT LIST SECTION -->'
    
    if old_str_crlf in c:
        c = c.replace(old_str_crlf, new_str_crlf)
        print(f"Fixed CRLF in {path}")
    elif old_str in c:
        c = c.replace(old_str, new_str)
        print(f"Fixed LF in {path}")
    else:
        print(f"Pattern not found in {path}")

    with open(path, 'w', encoding='utf-8') as f:
        f.write(c)

