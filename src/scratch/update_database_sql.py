with open('Database/database.sql', 'r', encoding='utf-8') as f:
    sql = f.read()

# 1. Update line 1512:
old_insert_user2 = "(N'Nguyễn Tiến Đạt (Khách Hàng)', 'datnguyen632009@gmail.com', 'Datnguyen2009@', '', '0914340309', N'498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng', '048200000002', '048200000002', 'Customer', 'Active', 0, '2000-08-20', 'datnguyen632009');"
new_insert_user2 = "(N'Nguyễn Tiến Đạt', 'datnguyen632009@gmail.com', 'Datnguyen2009@', '', '0914340309', N'498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng', '048209002281', '048209002281', 'Customer', 'Active', 0, '2000-08-20', 'datnguyen632009');"

if old_insert_user2 in sql:
    sql = sql.replace(old_insert_user2, new_insert_user2)
    print("Replaced old_insert_user2 in database.sql")
else:
    print("old_insert_user2 not found directly, checking variations...")

# 2. Update end of file update block:
old_update_block = """-- [SYNC_PROFILE_USER_DATNGUYEN632009@GMAIL.COM_START]
IF EXISTS (SELECT 1 FROM NGUOI_DUNG WHERE Email = 'datnguyen632009@gmail.com' OR Username = 'datnguyen632009')
BEGIN
    UPDATE NGUOI_DUNG SET 
        HoTen = N'Nguyễn Tiến Đạt (Khách Hàng)',
        SoDienThoai = '0914340309',
        DiaChi = N'498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng',
        CCCD = '048200000002',
        MaSoThue = '048200000002',
        NgaySinh = '2000-08-20',
        Username = 'datnguyen632009'
    WHERE Email = 'datnguyen632009@gmail.com' OR Username = 'datnguyen632009';
END;
GO
-- [SYNC_PROFILE_USER_DATNGUYEN632009@GMAIL.COM_END]"""

new_update_block = """-- [SYNC_PROFILE_USER_DATNGUYEN632009@GMAIL.COM_START]
IF EXISTS (SELECT 1 FROM NGUOI_DUNG WHERE Email = 'datnguyen632009@gmail.com' OR Username = 'datnguyen632009')
BEGIN
    UPDATE NGUOI_DUNG SET 
        HoTen = N'Nguyễn Tiến Đạt',
        SoDienThoai = '0914340309',
        DiaChi = N'498/6 Nguyễn Tri Phương, Phường Hòa Cường Bắc, Quận Hải Châu, Thành Phố Đà Nẵng',
        CCCD = '048209002281',
        MaSoThue = '048209002281',
        VaiTro = 'Customer',
        NgaySinh = '2000-08-20',
        Username = 'datnguyen632009'
    WHERE Email = 'datnguyen632009@gmail.com' OR Username = 'datnguyen632009';
END;
GO
-- [SYNC_PROFILE_USER_DATNGUYEN632009@GMAIL.COM_END]"""

# normalize line endings for match
old_update_block_crlf = old_update_block.replace('\n', '\r\n')
new_update_block_crlf = new_update_block.replace('\n', '\r\n')

if old_update_block in sql:
    sql = sql.replace(old_update_block, new_update_block)
    print("Replaced old_update_block (LF)")
elif old_update_block_crlf in sql:
    sql = sql.replace(old_update_block_crlf, new_update_block_crlf)
    print("Replaced old_update_block (CRLF)")
else:
    print("old_update_block not found directly")

with open('Database/database.sql', 'w', encoding='utf-8') as f:
    f.write(sql)
print("Updated Database/database.sql successfully!")

