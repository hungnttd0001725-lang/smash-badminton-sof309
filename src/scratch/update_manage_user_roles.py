import re

def update_file(path):
    with open(path, 'r', encoding='utf-8') as f:
        content = f.read()

    # 1. Remove technician in view profile modal
    content = re.sub(
        r'<c:when test="\$\{u\.vaiTro == \'Technician\' \|\| u\.vaiTro == \'Kỹ thuật viên\'\}">.*?</c:when>\r?\n?',
        '',
        content
    )

    # 2. Update edit modal select options: remove Staff, Technician, Warehouse
    pattern_edit = r'(<select name="vaiTro"[^>]*>)\s*<option value="Customer"[^>]*>.*?</select>'
    replacement_edit = r'''\1
                                                    <option value="Customer" ${u.vaiTro != 'Admin' ? 'selected' : ''}>Khách hàng (Customer)</option>
                                                    <option value="Admin" ${u.vaiTro == 'Admin' ? 'selected' : ''}>Quản trị viên (Admin)</option>
                                                </select>'''
    content = re.sub(pattern_edit, replacement_edit, content, flags=re.DOTALL)

    # 3. Update add modal select options
    pattern_add = r'(<div class="col-md-3">\s*<label class="form-label[^"]*">Vai trò\s*<span class="text-danger">\*</span></label>\s*<select name="vaiTro" class="form-select">)\s*<option value="Customer"[^>]*>.*?</select>'
    replacement_add = r'''\1
                                                <option value="Customer" selected>Khách hàng (Customer)</option>
                                                <option value="Admin">Quản trị viên (Admin)</option>
                                            </select>'''
    content = re.sub(pattern_add, replacement_add, content, flags=re.DOTALL)

    # 4. Comments
    content = content.replace(
        '<!-- Vai Trò (Đầy đủ 5 vai trò: Admin, Staff, Technician, Warehouse, Customer) -->',
        '<!-- Vai Trò (2 vai trò: Admin, Customer) -->'
    )

    with open(path, 'w', encoding='utf-8') as f:
        f.write(content)
    print(f'Successfully updated: {path}')

update_file('src/main/webapp/views/admin/manage_user_v1.jsp')
update_file('src/main/webapp/views/admin/manage_user_v2.jsp')
