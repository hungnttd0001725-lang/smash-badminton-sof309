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

const sourceWebapp = path.join(__dirname, '../src/main/webapp');
const targetWebapp = path.join(__dirname, '../target/Java_web_mvc-1.0-SNAPSHOT');

if (fs.existsSync(targetWebapp)) {
    console.log('Syncing from ' + sourceWebapp + ' to ' + targetWebapp);
    copyRecursiveSync(sourceWebapp, targetWebapp);
    console.log('[OK] All webapp files synced to target runtime directory successfully.');
} else {
    console.log('[WARN] Target webapp directory does not exist: ' + targetWebapp);
}
