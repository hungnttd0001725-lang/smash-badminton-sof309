const fs = require('fs');
const path = require('path');

function copyRecursiveSync(src, dest) {
    if (!fs.existsSync(src)) return;
    const stats = fs.statSync(src);
    if (stats.isDirectory()) {
        if (!fs.existsSync(dest)) {
            fs.mkdirSync(dest, { recursive: true });
        }
        fs.readdirSync(src).forEach(childItemName => {
            copyRecursiveSync(path.join(src, childItemName), path.join(dest, childItemName));
        });
    } else {
        const destDir = path.dirname(dest);
        if (!fs.existsSync(destDir)) {
            fs.mkdirSync(destDir, { recursive: true });
        }
        fs.copyFileSync(src, dest);
    }
}

// 1. Sync webapp
const srcWebapp = path.join(__dirname, '../src/main/webapp');
const targetWebapp = path.join(__dirname, '../target/Java_web_mvc-1.0-SNAPSHOT');
copyRecursiveSync(srcWebapp, targetWebapp);
console.log('[OK] Synced webapp to ' + targetWebapp);

// 2. Sync classes
const srcClasses = path.join(__dirname, '../target/classes');
const targetClasses = path.join(__dirname, '../target/Java_web_mvc-1.0-SNAPSHOT/WEB-INF/classes');
copyRecursiveSync(srcClasses, targetClasses);
console.log('[OK] Synced compiled classes to ' + targetClasses);
