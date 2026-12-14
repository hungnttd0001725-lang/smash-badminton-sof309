const fs = require('fs');
const path = require('path');

const filePath = path.join(__dirname, '../src/main/java/com/javaweb/servlet/AdminDashboardServlet.java');
let code = fs.readFileSync(filePath, 'utf8');

const targetV2 = 'request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "dashboard_v2")).forward(request, response);';
const replaceV2 = 'request.getRequestDispatcher("/views/admin/dashboard_v2.jsp").forward(request, response);';

const targetV1 = 'request.getRequestDispatcher(ViewResolver.resolve(request, "admin", "dashboard")).forward(request, response);';
const replaceV1 = 'request.getRequestDispatcher("/views/admin/dashboard_v1.jsp").forward(request, response);';

code = code.replace(targetV2, replaceV2);
code = code.replace(targetV1, replaceV1);

fs.writeFileSync(filePath, code, 'utf8');
console.log('[OK] AdminDashboardServlet.java fixed successfully.');
