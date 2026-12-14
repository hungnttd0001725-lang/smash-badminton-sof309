const fs = require('fs');
const path = require('path');

const filePath = path.join(__dirname, '../src/main/webapp/views/admin/system_config_v2.jsp');
let content = fs.readFileSync(filePath, 'utf8');

// 1. Thêm CSS classes vào <head>
const styleBlock = `    <style>
        .config-card-gradient {
            background: linear-gradient(135deg, rgba(15, 23, 42, 0.92) 0%, rgba(20, 30, 50, 0.85) 100%) !important;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5) !important;
        }
        .config-card-border-danger {
            border: 1px solid rgba(239, 68, 68, 0.6) !important;
        }
        .config-card-border-success {
            border: 1px solid rgba(34, 197, 94, 0.35) !important;
        }
        .config-card-border-warning {
            border: 1px solid rgba(245, 158, 11, 0.6) !important;
        }
        .config-card-border-cyan {
            border: 1px solid rgba(6, 182, 212, 0.35) !important;
        }
        .config-icon-box {
            background: rgba(255, 255, 255, 0.06) !important;
            border: 1px solid rgba(255, 255, 255, 0.1) !important;
        }
        .config-badge-warning {
            background: rgba(245, 158, 11, 0.2) !important;
            color: #fbbf24 !important;
            border: 1px solid rgba(245, 158, 11, 0.4) !important;
        }
        .config-badge-cyan {
            background: rgba(6, 182, 212, 0.2) !important;
            color: #38bdf8 !important;
            border: 1px solid rgba(6, 182, 212, 0.4) !important;
        }
    </style>\n</head>`;

if (!content.includes('config-card-gradient')) {
    content = content.replace('</head>', styleBlock);
}

// 2. Thay thế card 1
content = content.replace(
    /<div class="card p-4 h-100 rounded-4" style="background: linear-gradient\(135deg, rgba\(15, 23, 42, 0\.92\) 0%, rgba\(20, 30, 50, 0\.85\) 100%\) !important; border: 1px solid \$\{isMaintenance \? 'rgba\(239, 68, 68, 0\.6\)' : 'rgba\(34, 197, 94, 0\.35\)'\} !important; box-shadow: 0 10px 30px rgba\(0,0,0,0\.5\) !important;">/,
    '<div class="card p-4 h-100 rounded-4 config-card-gradient ${isMaintenance ? \'config-card-border-danger\' : \'config-card-border-success\'}">'
);

// 3. Thay thế icon 1
content = content.replace(
    /<div class="p-3 rounded-4" style="background: rgba\(255, 255, 255, 0\.06\); border: 1px solid rgba\(255, 255, 255, 0\.1\); color: \$\{isMaintenance \? '#f87171' : '#34d399'\};">/,
    '<div class="p-3 rounded-4 config-icon-box ${isMaintenance ? \'text-danger\' : \'text-success\'}">'
);

// 4. Thay thế card 2
content = content.replace(
    /<div class="card p-4 h-100 rounded-4" style="background: linear-gradient\(135deg, rgba\(15, 23, 42, 0\.92\) 0%, rgba\(20, 30, 50, 0\.85\) 100%\) !important; border: 1px solid \$\{isKillSwitchActive \? 'rgba\(245, 158, 11, 0\.6\)' : 'rgba\(6, 182, 212, 0\.35\)'\} !important; box-shadow: 0 10px 30px rgba\(0,0,0,0\.5\) !important;">/,
    '<div class="card p-4 h-100 rounded-4 config-card-gradient ${isKillSwitchActive ? \'config-card-border-warning\' : \'config-card-border-cyan\'}">'
);

// 5. Thay thế badge kill-switch
content = content.replace(
    /<span class="badge rounded-pill px-3 py-1\.5 mb-2 font-mono" style="background: \$\{isKillSwitchActive \? 'rgba\(245, 158, 11, 0\.2\)' : 'rgba\(6, 182, 212, 0\.2\)'\}; color: \$\{isKillSwitchActive \? '#fbbf24' : '#38bdf8'\}; border: 1px solid \$\{isKillSwitchActive \? 'rgba\(245, 158, 11, 0\.4\)' : 'rgba\(6, 182, 212, 0\.4\)'\};">/,
    '<span class="badge rounded-pill px-3 py-1.5 mb-2 font-mono ${isKillSwitchActive ? \'config-badge-warning\' : \'config-badge-cyan\'}">'
);

// 6. Thay thế icon 2
content = content.replace(
    /<div class="p-3 rounded-4" style="background: rgba\(255, 255, 255, 0\.06\); border: 1px solid rgba\(255, 255, 255, 0\.1\); color: \$\{isKillSwitchActive \? '#fbbf24' : '#38bdf8'\};">/,
    '<div class="p-3 rounded-4 config-icon-box ${isKillSwitchActive ? \'text-warning\' : \'text-info\'}">'
);

fs.writeFileSync(filePath, content, 'utf8');
console.log('system_config_v2.jsp successfully fixed!');
