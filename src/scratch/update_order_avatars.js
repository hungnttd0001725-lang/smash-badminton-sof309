const fs = require('fs');

function updateFile(filePath, isV2) {
    let content = fs.readFileSync(filePath, 'utf8');
    const isCrlf = content.includes('\r\n');
    const nl = isCrlf ? '\r\n' : '\n';

    let targetOld = '';
    if (!isV2) {
        targetOld = [
            '                                        <td class="text-start">',
            '                                            <span class="fw-bold text-dark d-block text-truncate" style="max-width: 220px;">${not empty userNames[o.maNguoiDung] ? userNames[o.maNguoiDung] : \'Khách vãng lai\'}</span> ',
            '                                            <span class="text-muted small font-mono" style="font-size: 0.75rem;">User ID: #${o.maNguoiDung}</span>',
            '                                        </td>'
        ].join(nl);
    } else {
        targetOld = [
            '                                        <td class="text-start">',
            '                                            <span class=" d-block text-truncate text-white" style="max-width: 220px;">${not empty userNames[o.maNguoiDung] ? userNames[o.maNguoiDung] : \'Khách vãng lai\'}</span> ',
            '                                            <span class="text-muted small font-mono" style="font-size: 0.75rem;">User ID: #${o.maNguoiDung}</span>',
            '                                        </td>'
        ].join(nl);
    }

    const nameClass = !isV2 ? 'fw-bold text-dark d-block text-truncate' : 'd-block text-truncate text-white fw-bold';
    const subClass = !isV2 ? 'text-muted small font-mono' : 'text-white-50 small font-mono';
    const avatarBorder = !isV2 ? 'rounded-circle border shadow-xs' : 'rounded-circle border border-secondary shadow-xs';
    const fallbackBadge = !isV2 
        ? 'rounded-circle bg-success-subtle text-success fw-bold justify-content-center align-items-center border shadow-xs'
        : 'rounded-circle bg-dark text-info border border-info border-opacity-50 fw-bold justify-content-center align-items-center shadow-xs';
    const fallbackBadgeStatic = !isV2
        ? 'rounded-circle bg-success-subtle text-success fw-bold d-flex justify-content-center align-items-center border shadow-xs'
        : 'rounded-circle bg-dark text-info border border-info border-opacity-50 fw-bold d-flex justify-content-center align-items-center shadow-xs';

    const replacement = [
        '                                        <td class="text-start">',
        '                                            <c:set var="custObj" value="${userMap[o.maNguoiDung]}" />',
        '                                            <c:set var="custName" value="${not empty custObj ? custObj.hoTen : (not empty userNames[o.maNguoiDung] ? userNames[o.maNguoiDung] : \'Khách vãng lai\')}" />',
        '                                            <c:set var="custAvatar" value="" />',
        '                                            <c:choose>',
        '                                                <c:when test="${not empty custObj and not empty custObj.hinhAnh}">',
        '                                                    <c:set var="custAvatar" value="${fn:startsWith(custObj.hinhAnh, \'http\') ? custObj.hinhAnh : pageContext.request.contextPath.concat(\'/\').concat(custObj.hinhAnh)}" />',
        '                                                </c:when>',
        '                                                <c:when test="${not empty custObj and not empty custObj.avatarUrl and not fn:endsWith(custObj.avatarUrl, \'default-avatar.svg\')}">',
        '                                                    <c:set var="custAvatar" value="${fn:startsWith(custObj.avatarUrl, \'http\') ? custObj.avatarUrl : pageContext.request.contextPath.concat(\'/\').concat(custObj.avatarUrl)}" />',
        '                                                </c:when>',
        '                                            </c:choose>',
        '                                            <div class="d-flex align-items-center gap-2">',
        '                                                <div class="position-relative flex-shrink-0" style="width: 36px; height: 36px;">',
        '                                                    <c:choose>',
        '                                                        <c:when test="${not empty custAvatar}">',
        '                                                            <img src="${custAvatar}" alt="${fn:escapeXml(custName)}" class="' + avatarBorder + '" style="width: 36px; height: 36px; object-fit: cover;" onerror="this.style.display=\'none\';this.nextElementSibling.style.display=\'flex\';">',
        '                                                            <div class="' + fallbackBadge + '" style="width: 36px; height: 36px; font-size: 13px; display: none;">${fn:substring(custName, 0, 1)}</div>',
        '                                                        </c:when>',
        '                                                        <c:otherwise>',
        '                                                            <div class="' + fallbackBadgeStatic + '" style="width: 36px; height: 36px; font-size: 13px;">${fn:substring(custName, 0, 1)}</div>',
        '                                                        </c:otherwise>',
        '                                                    </c:choose>',
        '                                                </div>',
        '                                                <div class="min-w-0">',
        '                                                    <span class="' + nameClass + '" style="max-width: 170px;" title="${fn:escapeXml(custName)}">${custName}</span>',
        '                                                    <span class="' + subClass + '" style="font-size: 0.72rem;">User ID: #${o.maNguoiDung}</span>',
        '                                                </div>',
        '                                            </div>',
        '                                        </td>'
    ].join(nl);

    if (content.includes(targetOld)) {
        content = content.replace(targetOld, replacement);
        fs.writeFileSync(filePath, content, 'utf8');
        console.log('SUCCESS: Updated ' + filePath);
    } else {
        console.error('ERROR: targetOld not found in ' + filePath);
    }
}

updateFile('src/main/webapp/views/admin/manage_order_v1.jsp', false);
updateFile('src/main/webapp/views/admin/manage_order_v2.jsp', true);

