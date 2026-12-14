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
        path: '/badmintonshop.vn/admin/dashboard/V1',
        headers: { 'Cookie': jsessionId }
    }, (res1) => {
        let body1 = '';
        res1.on('data', c => body1 += c);
        res1.on('end', () => {
            console.log('=== KIỂM TRA ĐỒNG BỘ TRÊN DASHBOARD V1 ===');
            console.log('Dashboard V1 Status:', res1.statusCode);
            const checks = ['Nhà cung cấp', 'Nhập hàng', 'Căng cước đan vợt', 'Phân ca làm việc', 'Quản Lý Đơn Hàng', 'Xuất Báo Cáo'];
            for (const chk of checks) {
                console.log(`[${body1.includes(chk) ? 'PASS' : 'FAIL'}] V1 Chứa "${chk}"`);
            }
        });
    });
});

req.write(postData);
req.end();
