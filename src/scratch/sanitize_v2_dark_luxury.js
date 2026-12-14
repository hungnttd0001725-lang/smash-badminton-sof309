const fs = require('fs');
const path = require('path');

const adminDir = path.join(__dirname, '../src/main/webapp/views/admin');
const files = fs.readdirSync(adminDir).filter(f => f.endsWith('_v2.jsp'));

console.log(`Found ${files.length} v2 files to sanitize.`);

let modifiedCount = 0;

files.forEach(file => {
    const filePath = path.join(adminDir, file);
    let content = fs.readFileSync(filePath, 'utf8');
    const original = content;

    // 1. Replace bg-white in card headers
    content = content.replace(/class="card-header bg-white\b/g, 'class="card-header" style="background: rgba(11, 18, 33, 0.95) !important; border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;"');
    content = content.replace(/class="card-header bg-white border-bottom\b/g, 'class="card-header" style="background: rgba(11, 18, 33, 0.95) !important; border-bottom: 1px solid rgba(255, 255, 255, 0.1) !important;"');

    // 2. Replace thead table-light
    content = content.replace(/<thead class="table-light">/g, '<thead style="background: rgba(15, 23, 42, 0.98); border-bottom: 1px solid rgba(255, 255, 255, 0.12); color: #cbd5e1;">');

    // 3. Replace standalone bg-white on cards
    content = content.replace(/\bbg-white\b/g, (match, offset, str) => {
        // Don't replace if it's already part of bg-white bg-opacity
        const sub = str.substring(Math.max(0, offset - 20), offset + 30);
        if (sub.includes('bg-opacity') || sub.includes('btn-close-white') || sub.includes('border-white')) {
            return match;
        }
        return '';
    });

    // 4. Replace standalone bg-light on badges and icon boxes
    content = content.replace(/\bbg-light\b/g, (match, offset, str) => {
        const sub = str.substring(Math.max(0, offset - 20), offset + 30);
        if (sub.includes('bg-opacity')) return match;
        return '';
    });

    // 5. Replace text-dark in headers or table cells inside v2
    content = content.replace(/<h([1-6])([^>]*)class="([^"]*)\btext-dark\b([^"]*)"/g, '<h$1$2class="$3text-white$4"');
    content = content.replace(/<span([^>]*)class="([^"]*)\btext-dark\b([^"]*)"/g, '<span$1class="$3text-white$4"');

    if (content !== original) {
        fs.writeFileSync(filePath, content, 'utf8');
        modifiedCount++;
        console.log(`Sanitized: ${file}`);
    }
});

console.log(`Done. Modified ${modifiedCount} files.`);
