const fs = require('fs');
const path = require('path');

const adminDir = path.join(__dirname, '../src/main/webapp/views/admin');
const files = fs.readdirSync(adminDir).filter(f => f.endsWith('_v2.jsp'));

files.forEach(file => {
    const filePath = path.join(adminDir, file);
    let content = fs.readFileSync(filePath, 'utf8');
    let original = content;

    // 1. Fix broken badge in dashboard_v2.jsp
    if (file === 'dashboard_v2.jsp') {
        const brokenStr = `<span class="')}text-white$4">`;
        const fixedStr = `<span class="badge rounded-pill \${ro.TrangThai == 'Đã giao' || ro.TrangThai == 'Hoàn thành' ? 'bg-success text-white' : (ro.TrangThai == 'Đã hủy' ? 'bg-danger text-white' : 'bg-warning text-dark')} px-2.5 py-1">`;
        if (content.includes(brokenStr)) {
            content = content.replace(brokenStr, fixedStr);
        }
    }

    // 2. Fix broken system_config_v2.jsp if any remaining
    if (file === 'system_config_v2.jsp') {
        const brokenSys = `<span class="' : 'bg-info text-white'} rounded-pill px-3 py-1.5 mb-2 font-monotext-white$4">`;
        const fixedSys = `<span class="badge rounded-pill px-3 py-1.5 mb-2 font-mono" style="background: \${isKillSwitchActive ? 'rgba(245, 158, 11, 0.2)' : 'rgba(6, 182, 212, 0.2)'}; color: \${isKillSwitchActive ? '#fbbf24' : '#38bdf8'}; border: 1px solid \${isKillSwitchActive ? 'rgba(245, 158, 11, 0.4)' : 'rgba(6, 182, 212, 0.4)'};">`;
        if (content.includes(brokenSys)) {
            content = content.replace(brokenSys, fixedSys);
        }
    }

    // 3. Fix all text-white$4 joined tokens
    content = content.replace(/([a-zA-Z0-9_\-]+)text-white\$4/g, '$1 text-white');
    content = content.replace(/text-white\$4/g, 'text-white');

    if (content !== original) {
        fs.writeFileSync(filePath, content, 'utf8');
        console.log(`[FIXED]: ${file}`);
    }
});

console.log('Finished fixing all corrupted v2 files.');
