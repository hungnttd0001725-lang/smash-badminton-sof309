const http = require('http');
const querystring = require('querystring');
const fs = require('fs');

const postData = querystring.stringify({
    username: 'admin@badminton.com',
    password: 'admin123'
});

const req = http.request({
    hostname: 'localhost',
    port: 8080,
    path: '/badmintonshop.vn/login',
    method: 'POST',
    headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
        'Content-Length': Buffer.byteLength(postData)
    }
}, (res) => {
    let cookies = res.headers['set-cookie'];
    console.log('Login Status:', res.statusCode);

    let jsessionId = '';
    if (cookies) {
        for (const c of cookies) {
            if (c.startsWith('JSESSIONID=')) {
                jsessionId = c.split(';')[0];
                break;
            }
        }
    }

    http.get({
        hostname: 'localhost',
        port: 8080,
        path: '/badmintonshop.vn/admin/dashboard/V2',
        headers: {
            'Cookie': jsessionId
        }
    }, (res2) => {
        let body = '';
        res2.on('data', c => body += c);
        res2.on('end', () => {
            console.log('Dashboard V2 Status:', res2.statusCode);
            fs.writeFileSync('scratch/dashboard_v2_response.html', body, 'utf8');
            console.log('HTML Length:', body.length);
            
            const checks = [
                'navbar-admin-vip',
                'Quản Lý Đơn Hàng',
                'Xuất Báo Cáo',
                'Kỳ báo cáo:',
                'Doanh Thu Thuần',
                'Chi Tiết Đơn Hàng Theo Trạng Thái Trong Kỳ',
                'Hỏi AI Copilot',
                'Nhà cung cấp',
                'Nhập hàng',
                'Căng cước đan vợt',
                'Phân ca làm việc'
            ];

            console.log('=== CHI TIẾT KIỂM TRA ĐỒNG BỘ TÍNH NĂNG V1 & V2 ===');
            for (const chk of checks) {
                console.log(`[${body.includes(chk) ? 'PASS' : 'FAIL'}] Chứa "${chk}"`);
            }
        });
    });
});

req.write(postData);
req.end();
