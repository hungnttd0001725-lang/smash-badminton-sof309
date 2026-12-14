import re

with open('src/main/webapp/views/client/warranty_claim_v1.jsp', 'r', encoding='utf-8') as f:
    content = f.read()

# 1. Fix "Thời Gian &amp; Tình Trạng Bảo Hành"
content = re.sub(
    r'<i class="bi bi-clock-history text-success"></i>\s*Thời [Gg]ian &amp;? [Tt]ình [Tt]rạng [Bb]ảo [Hh]ành',
    r'<i class="bi bi-clock-history text-success"></i> Thời Gian &amp; Tình Trạng Bảo Hành',
    content
)

# 2. Fix the commitment sentence onto one line
camket_pattern = r'Tôi cam kết cây vợt trên là chính hãng mua tại hệ thống\s+BADMINTON SHOP và tình trạng nứt/gãy không xuất phát từ việc đập\s+vợt, cạch vợt với đồng đội\.'
camket_replacement = r'Tôi cam kết cây vợt trên là chính hãng mua tại hệ thống BADMINTON SHOP và tình trạng nứt/gãy không xuất phát từ việc đập vợt, cạch vợt với đồng đội.'

content = re.sub(camket_pattern, camket_replacement, content)

with open('src/main/webapp/views/client/warranty_claim_v1.jsp', 'w', encoding='utf-8') as f:
    f.write(content)

print('Updated warranty_claim_v1.jsp formatting successfully')

