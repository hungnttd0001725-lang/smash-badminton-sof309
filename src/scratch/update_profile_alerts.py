import re

def update_v1():
    path = 'src/main/webapp/views/client/profile_v1.jsp'
    with open(path, 'r', encoding='utf-8') as f:
        text = f.read()

    old_block = """                        <c:if test="${not empty errorMessage}">
                            <div class="alert alert-danger border-0 bg-danger-subtle text-danger py-3 px-4 rounded-4 mb-4 d-flex align-items-center shadow-sm">
                                <i class="bi bi-exclamation-triangle-fill fs-5 me-2 flex-shrink-0"></i>
                                <div class="fw-semibold"><c:out value="${errorMessage}"/></div>
                            </div>
                        </c:if>"""

    new_block = """                        <c:if test="${not empty errorMessage and not fn:contains(errorMessage, 'Quản trị Admin') and not fn:contains(errorMessage, 'khu vực Quản trị') and not fn:contains(errorMessage, 'không có quyền')}">
                            <div class="alert alert-danger border-0 bg-danger-subtle text-danger py-3 px-4 rounded-4 mb-4 d-flex align-items-center shadow-sm">
                                <i class="bi bi-exclamation-triangle-fill fs-5 me-2 flex-shrink-0"></i>
                                <div class="fw-semibold"><c:out value="${errorMessage}"/></div>
                            </div>
                        </c:if>
                        <c:remove var="errorMessage" scope="session"/>
                        <c:remove var="successMessage" scope="session"/>"""

    if old_block in text:
        text = text.replace(old_block, new_block)
        with open(path, 'w', encoding='utf-8') as f:
            f.write(text)
        print("SUCCESS: profile_v1.jsp updated!")
    else:
        print("ERROR: old_block not found in profile_v1.jsp")

def update_v2():
    path = 'src/main/webapp/views/client/profile_v2.jsp'
    with open(path, 'r', encoding='utf-8') as f:
        text = f.read()

    old_block = """        <c:if test="${not empty errorMessage}">
            <div class="alert alert-danger d-flex align-items-center gap-2 mb-4" style="background: rgba(239, 68, 68, 0.15); border: 1.5px solid rgba(239, 68, 68, 0.35); color: #fca5a5; border-radius: 16px;">
                <i class="bi bi-exclamation-triangle-fill fs-5"></i>
                <div class="fw-semibold"><c:out value="${errorMessage}"/></div>
            </div>
        </c:if>"""

    new_block = """        <c:if test="${not empty errorMessage and not fn:contains(errorMessage, 'Quản trị Admin') and not fn:contains(errorMessage, 'khu vực Quản trị') and not fn:contains(errorMessage, 'không có quyền')}">
            <div class="alert alert-danger d-flex align-items-center gap-2 mb-4" style="background: rgba(239, 68, 68, 0.15); border: 1.5px solid rgba(239, 68, 68, 0.35); color: #fca5a5; border-radius: 16px;">
                <i class="bi bi-exclamation-triangle-fill fs-5"></i>
                <div class="fw-semibold"><c:out value="${errorMessage}"/></div>
            </div>
        </c:if>
        <c:remove var="errorMessage" scope="session"/>
        <c:remove var="successMessage" scope="session"/>"""

    if old_block in text:
        text = text.replace(old_block, new_block)
        with open(path, 'w', encoding='utf-8') as f:
            f.write(text)
        print("SUCCESS: profile_v2.jsp updated!")
    else:
        print("ERROR: old_block not found in profile_v2.jsp")

update_v1()
update_v2()

