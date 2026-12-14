const fs = require('fs');

function updateFooter(file) {
    let content = fs.readFileSync(file, 'utf8');
    const oldStr = `<a href="\${pageContext.request.contextPath}/invoice/lookup"><i\r\n                                                class="bi bi-chevron-right"></i>Tra cứu HĐ &amp; MST</a>`;
    const oldStrLF = `<a href="\${pageContext.request.contextPath}/invoice/lookup"><i\n                                                class="bi bi-chevron-right"></i>Tra cứu HĐ &amp; MST</a>`;
    const oldStrInline = `<a href="\${pageContext.request.contextPath}/invoice/lookup"><i class="bi bi-chevron-right"></i>Tra cứu HĐ &amp; MST</a>`;

    const newTarget = `<a href="\${pageContext.request.contextPath}/invoice/lookup?type=mst\${not empty sessionScope.user.maSoThue ? ('&mst=' += sessionScope.user.maSoThue) : (not empty sessionScope.user.cccd ? ('&mst=' += sessionScope.user.cccd) : '')}">`;

    if (content.includes(oldStr)) {
        content = content.replace(oldStr, `<a href="\${pageContext.request.contextPath}/invoice/lookup?type=mst\${not empty sessionScope.user.maSoThue ? ('&mst=' += sessionScope.user.maSoThue) : (not empty sessionScope.user.cccd ? ('&mst=' += sessionScope.user.cccd) : '')}"><i\r\n                                                class="bi bi-chevron-right"></i>Tra cứu HĐ &amp; MST</a>`);
        fs.writeFileSync(file, content, 'utf8');
        console.log('Updated ' + file);
    } else if (content.includes(oldStrLF)) {
        content = content.replace(oldStrLF, `<a href="\${pageContext.request.contextPath}/invoice/lookup?type=mst\${not empty sessionScope.user.maSoThue ? ('&mst=' += sessionScope.user.maSoThue) : (not empty sessionScope.user.cccd ? ('&mst=' += sessionScope.user.cccd) : '')}"><i\n                                                class="bi bi-chevron-right"></i>Tra cứu HĐ &amp; MST</a>`);
        fs.writeFileSync(file, content, 'utf8');
        console.log('Updated ' + file);
    } else if (content.includes(oldStrInline)) {
        content = content.replace(oldStrInline, `<a href="\${pageContext.request.contextPath}/invoice/lookup?type=mst\${not empty sessionScope.user.maSoThue ? ('&mst=' += sessionScope.user.maSoThue) : (not empty sessionScope.user.cccd ? ('&mst=' += sessionScope.user.cccd) : '')}"><i class="bi bi-chevron-right"></i>Tra cứu HĐ &amp; MST</a>`);
        fs.writeFileSync(file, content, 'utf8');
        console.log('Updated ' + file);
    } else {
        console.log('Pattern not matched in ' + file);
    }
}

updateFooter('src/main/webapp/views/layout/footer_v1.jsp');
updateFooter('src/main/webapp/views/layout/footer_v2.jsp');
