import re
import sys

# 1. Update manage_user_v1.jsp
with open('src/main/webapp/views/admin/manage_user_v1.jsp', 'r', encoding='utf-8') as f:
    u_content = f.read()

tech_css = '''
        .badge-role-technician {
            background-color: rgba(245, 158, 11, 0.15) !important;
            color: #b45309 !important;
        }
'''
if '.badge-role-technician' not in u_content:
    u_content = u_content.replace('.card-apex {', tech_css + '        .card-apex {')
    with open('src/main/webapp/views/admin/manage_user_v1.jsp', 'w', encoding='utf-8') as f:
        f.write(u_content)
    print('Updated manage_user_v1.jsp with badge-role-technician')

# 2. Update warranty_claim_v1.jsp
with open('src/main/webapp/views/client/warranty_claim_v1.jsp', 'r', encoding='utf-8') as f:
    w_content = f.read()

# Fix [Chờ Xác Nhận Mã Serial / Đơn Hàng]
w_content = re.sub(
    r'id="cardUserNameV1">\[Chờ Xác Nhận Mã Serial / Đơn\s+Hàng\]',
    'id="cardUserNameV1">[Chờ Xác Nhận Mã Serial / Đơn Hàng]',
    w_content
)

# Fix Mã Serial Khắc Laser Nón Vợt label
w_content = re.sub(
    r'Mã Serial Bảo Hành Sản Phẩm\s*<span\s+class="text-danger">\*</span>',
    'Mã Serial Khắc Laser Nón Vợt <span class="text-danger">*</span>',
    w_content
)

# Fix Logo &amp; Hình Ảnh Sản Phẩm Vợt
w_content = re.sub(
    r'Logo &amp; Hình Ảnh Sản\s+Phẩm Vợt',
    'Logo &amp; Hình Ảnh Sản Phẩm Vợt',
    w_content
)

with open('src/main/webapp/views/client/warranty_claim_v1.jsp', 'w', encoding='utf-8') as f:
    f.write(w_content)
print('Updated warranty_claim_v1.jsp successfully')

