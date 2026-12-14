const fs = require('fs');
const path = require('path');
const {
    Document,
    Packer,
    Paragraph,
    TextRun,
    Table,
    TableRow,
    TableCell,
    WidthType,
    AlignmentType,
    HeadingLevel,
    BorderStyle,
    ShadingType,
    PageBreak,
    Header,
    Footer,
    PageNumber
} = require('docx');

// Colors
const NAVY = '1B365D';
const BLUE = '0078D4';
const LIGHT_BG = 'F8FAFC';
const GRAY_BORDER = 'CBD5E1';
const TEXT_DARK = '0F172A';
const GREEN = '107C41';
const CODE_BG = 'F1F5F9';

function createHeading1(text) {
    return new Paragraph({
        heading: HeadingLevel.HEADING_1,
        children: [
            new TextRun({
                text: text,
                bold: true,
                size: 32, // 16pt
                color: NAVY,
                font: 'Segoe UI'
            })
        ],
        spacing: { before: 360, after: 180 }
    });
}

function createHeading2(text) {
    return new Paragraph({
        heading: HeadingLevel.HEADING_2,
        children: [
            new TextRun({
                text: text,
                bold: true,
                size: 26, // 13pt
                color: BLUE,
                font: 'Segoe UI'
            })
        ],
        spacing: { before: 240, after: 120 }
    });
}

function createHeading3(text) {
    return new Paragraph({
        heading: HeadingLevel.HEADING_3,
        children: [
            new TextRun({
                text: text,
                bold: true,
                size: 22, // 11pt
                color: '334155',
                font: 'Segoe UI'
            })
        ],
        spacing: { before: 180, after: 90 }
    });
}

function createParagraph(text, options = {}) {
    return new Paragraph({
        children: [
            new TextRun({
                text: text,
                size: options.size || 22, // 11pt
                color: options.color || TEXT_DARK,
                font: 'Segoe UI',
                bold: !!options.bold,
                italics: !!options.italic
            })
        ],
        alignment: options.alignment || AlignmentType.LEFT,
        spacing: { before: options.spaceBefore || 60, after: options.spaceAfter || 100, line: 276 }
    });
}

function createBullet(text, boldPrefix = '') {
    const children = [];
    if (boldPrefix) {
        children.push(new TextRun({
            text: boldPrefix + ' ',
            bold: true,
            size: 22,
            color: TEXT_DARK,
            font: 'Segoe UI'
        }));
    }
    children.push(new TextRun({
        text: text,
        size: 22,
        color: TEXT_DARK,
        font: 'Segoe UI'
    }));

    return new Paragraph({
        children: children,
        bullet: { level: 0 },
        spacing: { before: 40, after: 60, line: 260 }
    });
}

function createCodeBlock(codeLines) {
    return codeLines.map(line => new Paragraph({
        children: [
            new TextRun({
                text: line,
                font: 'Consolas',
                size: 19, // 9.5pt
                color: '1E293B'
            })
        ],
        shading: {
            type: ShadingType.CLEAR,
            fill: CODE_BG
        },
        spacing: { before: 20, after: 20, line: 240 }
    }));
}

function createAlertBox(title, content) {
    const table = new Table({
        width: { size: 100, type: WidthType.PERCENTAGE },
        rows: [
            new TableRow({
                children: [
                    new TableCell({
                        children: [
                            new Paragraph({
                                children: [
                                    new TextRun({ text: '💡 ' + title, bold: true, size: 22, color: BLUE, font: 'Segoe UI' })
                                ],
                                spacing: { before: 60, after: 60 }
                            }),
                            new Paragraph({
                                children: [
                                    new TextRun({ text: content, size: 21, color: '334155', font: 'Segoe UI', italics: true })
                                ],
                                spacing: { before: 0, after: 60 }
                            })
                        ],
                        shading: { type: ShadingType.CLEAR, fill: 'EFF6FF' },
                        margins: { top: 120, bottom: 120, left: 180, right: 180 },
                        borders: {
                            left: { style: BorderStyle.SINGLE, size: 24, color: BLUE },
                            top: { style: BorderStyle.NONE },
                            right: { style: BorderStyle.NONE },
                            bottom: { style: BorderStyle.NONE }
                        }
                    })
                ]
            })
        ]
    });
    return [table, new Paragraph({ spacing: { after: 120 } })];
}

function createStyledTable(headers, rows, colWidths = []) {
    const tableRows = [];

    // Header Row
    const headerCells = headers.map((h, i) => new TableCell({
        children: [
            new Paragraph({
                children: [new TextRun({ text: h, bold: true, size: 20, color: 'FFFFFF', font: 'Segoe UI' })],
                alignment: AlignmentType.CENTER,
                spacing: { before: 80, after: 80 }
            })
        ],
        width: colWidths[i] ? { size: colWidths[i], type: WidthType.PERCENTAGE } : undefined,
        shading: { type: ShadingType.CLEAR, fill: NAVY },
        margins: { top: 100, bottom: 100, left: 120, right: 120 },
        borders: {
            top: { style: BorderStyle.SINGLE, size: 4, color: NAVY },
            bottom: { style: BorderStyle.SINGLE, size: 8, color: NAVY },
            left: { style: BorderStyle.SINGLE, size: 4, color: GRAY_BORDER },
            right: { style: BorderStyle.SINGLE, size: 4, color: GRAY_BORDER }
        }
    }));
    tableRows.push(new TableRow({ children: headerCells }));

    // Data Rows
    rows.forEach((row, rowIndex) => {
        const isEven = rowIndex % 2 === 0;
        const cells = row.map((cellText, i) => {
            const isStatusCol = cellText === 'PASS' || cellText === 'FAIL';
            const textColor = cellText === 'PASS' ? GREEN : (cellText === 'FAIL' ? 'DC2626' : TEXT_DARK);
            const isBold = isStatusCol || i === 0;

            return new TableCell({
                children: [
                    new Paragraph({
                        children: [
                            new TextRun({
                                text: cellText,
                                size: 19,
                                color: textColor,
                                font: 'Segoe UI',
                                bold: isBold
                            })
                        ],
                        alignment: isStatusCol ? AlignmentType.CENTER : AlignmentType.LEFT,
                        spacing: { before: 60, after: 60 }
                    })
                ],
                width: colWidths[i] ? { size: colWidths[i], type: WidthType.PERCENTAGE } : undefined,
                shading: { type: ShadingType.CLEAR, fill: isEven ? 'FFFFFF' : LIGHT_BG },
                margins: { top: 80, bottom: 80, left: 120, right: 120 },
                borders: {
                    top: { style: BorderStyle.SINGLE, size: 2, color: GRAY_BORDER },
                    bottom: { style: BorderStyle.SINGLE, size: 2, color: GRAY_BORDER },
                    left: { style: BorderStyle.SINGLE, size: 2, color: GRAY_BORDER },
                    right: { style: BorderStyle.SINGLE, size: 2, color: GRAY_BORDER }
                }
            });
        });
        tableRows.push(new TableRow({ children: cells }));
    });

    return new Table({
        width: { size: 100, type: WidthType.PERCENTAGE },
        rows: tableRows
    });
}

async function generateDocx() {
    console.log('Đang khởi tạo tài liệu SOF309_AssignmentGD1_TD01725.docx...');

    const doc = new Document({
        styles: {
            default: {
                document: {
                    run: { font: 'Segoe UI', size: 22, color: TEXT_DARK }
                }
            }
        },
        sections: [
            {
                properties: {
                    page: {
                        margin: { top: 1440, right: 1440, bottom: 1440, left: 1440 }
                    }
                },
                headers: {
                    default: new Header({
                        children: [
                            new Paragraph({
                                children: [
                                    new TextRun({
                                        text: 'FPT POLYTECHNIC — SOF309: KIỂM THỬ NÂNG CAO CÙNG AI (JAVA) | FULL Y1–Y6',
                                        size: 16,
                                        color: '64748B',
                                        font: 'Segoe UI'
                                    })
                                ],
                                alignment: AlignmentType.RIGHT
                            })
                        ]
                    })
                },
                footers: {
                    default: new Footer({
                        children: [
                            new Paragraph({
                                children: [
                                    new TextRun({
                                        text: 'Mã SV / Lớp: TD01725 — Báo cáo Assignment Kiểm Thử Tự Động SOF309 — Trang ',
                                        size: 16,
                                        color: '64748B',
                                        font: 'Segoe UI'
                                    }),
                                    new TextRun({
                                        children: [PageNumber.CURRENT],
                                        size: 16,
                                        color: '64748B',
                                        font: 'Segoe UI',
                                        bold: true
                                    })
                                ],
                                alignment: AlignmentType.CENTER
                            })
                        ]
                    })
                },
                children: [
                    // ==========================================
                    // TRANG BÌA (COVER PAGE)
                    // ==========================================
                    new Paragraph({
                        children: [
                            new TextRun({
                                text: 'BỘ GIÁO DỤC VÀ ĐÀO TẠO\nTRƯỜNG CAO ĐẲNG FPT POLYTECHNIC',
                                bold: true,
                                size: 26,
                                color: NAVY,
                                font: 'Segoe UI'
                            })
                        ],
                        alignment: AlignmentType.CENTER,
                        spacing: { before: 300, after: 200 }
                    }),
                    new Paragraph({
                        children: [
                            new TextRun({
                                text: 'KHOA CÔNG NGHỆ THÔNG TIN — BỘ MÔN PHÁT TRIỂN PHẦN MỀM',
                                bold: true,
                                size: 22,
                                color: '475569',
                                font: 'Segoe UI'
                            })
                        ],
                        alignment: AlignmentType.CENTER,
                        spacing: { before: 0, after: 700 }
                    }),

                    new Paragraph({
                        children: [
                            new TextRun({
                                text: 'BÁO CÁO ASSIGNMENT TỔNG HỢP (Y1 – Y6)',
                                bold: true,
                                size: 40, // 20pt
                                color: BLUE,
                                font: 'Segoe UI'
                            })
                        ],
                        alignment: AlignmentType.CENTER,
                        spacing: { before: 200, after: 150 }
                    }),
                    new Paragraph({
                        children: [
                            new TextRun({
                                text: 'MÔN HỌC: KIỂM THỬ NÂNG CAO CÙNG AI (JAVA)\nMÃ MÔN: SOF309',
                                bold: true,
                                size: 28,
                                color: NAVY,
                                font: 'Segoe UI'
                            })
                        ],
                        alignment: AlignmentType.CENTER,
                        spacing: { before: 0, after: 300 }
                    }),

                    new Paragraph({
                        children: [
                            new TextRun({
                                text: 'ĐỀ TÀI THỰC NGHIỆM:\nKIỂM THỬ TỰ ĐỘNG JUNIT 5, SELENIUM WEBDRIVER 4 (POM), CI/CD GITHUB ACTIONS\nVÀ ỨNG DỤNG GEN AI + RAG CHO WEBSITE SMASH BADMINTON SHOP\n(HOÀN THÀNH ĐẦY ĐỦ YÊU CẦU Y1 ĐẾN Y6)',
                                italics: true,
                                size: 24,
                                color: '1E293B',
                                font: 'Segoe UI'
                            })
                        ],
                        alignment: AlignmentType.CENTER,
                        spacing: { before: 100, after: 900 }
                    }),

                    // Bảng thông tin sinh viên
                    createStyledTable(
                        ['HẠNG MỤC THÔNG TIN', 'CHI TIẾT THỰC HIỆN'],
                        [
                            ['Sinh viên thực hiện', 'Sinh viên FPT Polytechnic'],
                            ['Mã số SV / Lớp', 'TD01725'],
                            ['Giảng viên bộ môn', 'Giảng viên Hướng dẫn SOF309'],
                            ['Dự án áp dụng', 'SMASH Badminton Shop — Web MVC Java 21 / Jakarta Servlet 6.0 / SQL Server'],
                            ['Quy mô kiểm thử tự động', '485 Unit/Integration JUnit 5 Tests + 24 Smoke Tests + 32 Selenium UI Tests (100% PASS)'],
                            ['Trạng thái hoàn thành', '100% Toàn Bộ Yêu Cầu Y1, Y2, Y3, Y4, Y5, Y6']
                        ],
                        [40, 60]
                    ),

                    new Paragraph({
                        children: [new PageBreak()]
                    }),

                    // ==========================================
                    // MỤC LỤC & TỔNG QUAN
                    // ==========================================
                    createHeading1('MỤC LỤC BÁO CÁO ASSIGNMENT SOF309'),
                    createParagraph('Báo cáo này được xây dựng theo đúng chuẩn đề bài Assignment môn Kiểm thử nâng cao cùng AI (SOF309) của FPT Polytechnic, tổng hợp đầy đủ từ giai đoạn xây dựng ứng dụng tới hệ thống kiểm thử tự động toàn diện (JUnit 5, Selenium WebDriver 4 POM, GitHub Actions CI/CD và minh chứng AI 5 công đoạn):'),
                    createBullet('Tổng quan hệ thống SMASH Badminton Shop, kiến trúc phân tầng Layered Clean Architecture, danh mục 10 module nghiệp vụ và cấu hình Maven/Tomcat.', 'PHẦN 1: YÊU CẦU 1 (Y1) —'),
                    createBullet('Test Plan tổng quan, ứng dụng 4 kỹ thuật thiết kế Test Case (EP, BVA, Decision Table, State Transition), ma trận 18 Test Cases cốt lõi và minh chứng Prompt Gen AI + RAG.', 'PHẦN 2: YÊU CẦU 2 (Y2) —'),
                    createBullet('Cài đặt JUnit 5 Jupiter & Maven Surefire, bộ Test Script SOF309 (18/18 PASS), nhóm @Tag("smoke") (24/24 PASS) và toàn bộ hệ thống kiểm thử 485/485 JUnit 5 PASS.', 'PHẦN 3: YÊU CẦU 3 (Y3) —'),
                    createBullet('Kiểm thử giao diện tự động Selenium WebDriver 4 theo mô hình Page Object Model (POM) cho 3 luồng: Đăng nhập (20 cases), Đăng ký (7 cases) và CRUD Sản phẩm Admin (5 cases) — Tổng 32/32 PASS trên Chrome thực tế.', 'PHẦN 4: YÊU CẦU 4 (Y4) —'),
                    createBullet('Tích hợp CI/CD GitHub Actions (.github/workflows/maven-test.yml) trigger tự động push/pull_request, chạy nhóm smoke test (-Dgroups=smoke) và upload báo cáo Surefire lên Artifacts.', 'PHẦN 5: YÊU CẦU 5 (Y5) —'),
                    createBullet('Nhật ký ứng dụng AI xuyên suốt 5 công đoạn kiểm thử (Test Design RAG, Test Script POM, Stack Trace Debugging thực tế, CI/CD YAML, Code Review) và Tổng kết.', 'PHẦN 6 & 7: YÊU CẦU 6 & TỔNG KẾT —'),

                    ...createAlertBox(
                        'Cam kết chất lượng kỹ thuật',
                        'Dự án tuân thủ nghiêm ngặt nguyên tắc Antigravity Pro: Zero Placeholder (không mã giả, không TODO), 100% mã nguồn kiểm thử thực thi thật và độc lập hoàn toàn với database khi chạy unit test, đảm bảo tính tất định và chính xác tuyệt đối.'
                    ),

                    new Paragraph({ children: [new PageBreak()] }),

                    // ==========================================
                    // PHẦN 1: Y1 — TỔNG QUAN HỆ THỐNG PHẦN MỀM
                    // ==========================================
                    createHeading1('PHẦN 1: Y1 — TỔNG QUAN HỆ THỐNG VÀ XÂY DỰNG ỨNG DỤNG HOÀN CHỈNH'),
                    
                    createHeading2('1.1. Giới thiệu dự án SMASH Badminton Shop'),
                    createParagraph('Dự án SMASH Badminton Shop là một hệ thống thương mại điện tử chuyên nghiệp, giải quyết trọn vẹn bài toán kinh doanh bán lẻ dụng cụ cầu lông cao cấp (vợt Yonex, Victor, Li-Ning, Mizuno; giày thể thao; túi đựng vợt; cước cầu lông; phụ kiện quấn cán) kết hợp cung cấp dịch vụ kỹ thuật đan cước vợt chuẩn thi đấu quốc tế (BWF) và chính sách bảo hành điện tử quét mã laser.'),
                    createParagraph('Đối tượng người dùng của hệ thống bao gồm:'),
                    createBullet('Tìm kiếm sản phẩm, xem mô tả chiến đấu (Combat Specs), quản lý giỏ hàng, đặt hàng giao tận nơi (COD / Chuyển khoản ngân hàng / Mua trước trả sau - Công nợ), đặt lịch đan cước theo số kg yêu cầu và tra cứu hóa đơn điện tử.', '1. Khách hàng (VĐV / Người chơi cầu lông):'),
                    createBullet('Xử lý đơn hàng, điều phối xuất kho, tiếp nhận và hoàn thiện các ca đan cước đúng kỹ thuật, kích hoạt thẻ bảo hành điện tử.', '2. Nhân viên & Kỹ thuật viên:'),
                    createBullet('Xem báo cáo doanh thu tài chính PnL, quản lý sản phẩm, danh mục, người dùng, phân quyền RBAC và cấu hình hệ thống.', '3. Quản trị viên (Admin / Store Manager):'),

                    createHeading2('1.2. Kiến trúc phân tầng hệ thống (Layered Clean Architecture)'),
                    createParagraph('Hệ thống được thiết kế theo mô hình kiến trúc phân tầng sạch chuẩn doanh nghiệp, chia tách rõ ràng trách nhiệm giữa các thành phần nhằm đảm bảo tính mở rộng và khả năng kiểm thử tự động độc lập:'),
                    createBullet('Hơn 140 trang giao diện đa tầng kết hợp JSP, JSTL, Modern CSS/JS và React Dashboard, được điều phối tự động qua ViewResolver.', '1. Presentation Layer (Giao diện người dùng):'),
                    createBullet('Chuỗi 9 bộ lọc chặn đầu vào xử lý mã hóa UTF-8 (EncodingFilter), an toàn HTTP Headers (SecurityFilter), giới hạn tần suất request (RateLimitFilter), chống tấn công XSS (XSSFilter), kiểm soát thẻ CSRF Token (CSRFFilter), phân quyền RBAC (AuthFilter) và điều hướng phiên bản (VersionRoutingFilter).', '2. Filter & Interceptor Layer (Bảo mật & Điều hướng):'),
                    createBullet('Hơn 40 Servlet xử lý các yêu cầu HTTP GET/POST/AJAX, chịu trách nhiệm nhận tham số, gọi tầng xác thực dữ liệu tập trung (ValidationUtils), ủy quyền xử lý nghiệp vụ cho Service và chuyển tiếp tới View.', '3. Controller Layer (Bộ điều phối):'),
                    createBullet('Tập trung 100% quy tắc nghiệp vụ hệ thống gồm UserService, ProductService, OrderService, LoyaltyService, DocxInvoiceService, AICopilotService, ProvinceService.', '4. Service Layer (Nghiệp vụ cốt lõi):'),
                    createBullet('23 Data Access Objects (UserDAO, ProductDAO, OrderDAO, DichVuDanCuocDAO, BaoHanhSanPhamDAO...) giao tiếp với CSDL qua PreparedStatements, bảo vệ 100% khỏi lỗ hổng SQL Injection và quản lý Transaction nguyên tử (ACID).', '5. Data Access Layer (Truy xuất dữ liệu):'),
                    createBullet('Quản trị tài nguyên kết nối qua thư viện HikariCP 5.1.0 (Pool kích thước 15 kết nối, cơ chế rà soát rò rỉ Leak Detection 60s, tự động fallback sang DriverManager).', '6. Connection Pooling & Database:'),

                    createHeading2('1.3. Bảng danh mục chức năng nghiệp vụ chính của hệ thống'),
                    createParagraph('Dưới đây là bảng tổng hợp các module chức năng chính của website SMASH Badminton Shop:'),
                    createStyledTable(
                        ['STT', 'Mã Module', 'Tên Chức Năng', 'Mô Tả Nghiệp Vụ Cốt Lõi', 'Đối Tượng Sử Dụng'],
                        [
                            ['1', 'MOD_AUTH', 'Đăng ký & Đăng nhập', 'Đăng ký tài khoản với kiểm tra đủ 18 tuổi, định dạng CCCD, mã hóa mật khẩu PBKDF2-HMAC-SHA256 muối 32 ký tự.', 'Khách hàng / Tất cả'],
                            ['2', 'MOD_SEC', 'Bảo mật & Phân quyền', 'Chống Brute-force khóa tài khoản sau 5 lần sai, xác thực vai trò RBAC Admin/Staff/Technician/Customer.', 'Hệ thống / Admin'],
                            ['3', 'MOD_PROD', 'Danh mục & Sản phẩm', 'Hiển thị danh sách sản phẩm, bộ lọc thương hiệu, phân loại lối chơi (Công/Thủ/Cân bằng), ảnh đa góc độ.', 'Khách hàng'],
                            ['4', 'MOD_CART', 'Quản lý Giỏ hàng', 'Thêm, sửa, xóa sản phẩm, kiểm tra số lượng tồn kho, giới hạn mua tối đa 99 cái/lượt, tính tiền bằng BigDecimal.', 'Khách hàng'],
                            ['5', 'MOD_DISC', 'Voucher & Khuyến mãi', 'Áp dụng mã giảm giá Flash Sale theo % hoặc theo tiền mặt, sàn chặn giá trị âm (không bao giờ < 0đ).', 'Khách hàng'],
                            ['6', 'MOD_CHECK', 'Đặt hàng & Thanh toán', 'Thanh toán COD, Chuyển khoản QR ngân hàng hoặc Mua nợ công nợ B2B, lưu trữ địa chỉ 34 tỉnh thành.', 'Khách hàng'],
                            ['7', 'MOD_SERV', 'Dịch vụ Căng Cước BWF', 'Chọn loại cước, số kg căng vợt từ 8.0kg đến 14.5kg chuẩn BWF, phân công kỹ thuật viên đan vợt.', 'Khách / Kỹ thuật viên'],
                            ['8', 'MOD_WARR', 'Bảo hành Điện tử Laser', 'Kích hoạt và tra cứu bảo hành khung vợt bằng số Serial laser, quản lý lịch sử tiếp nhận bảo hành.', 'Khách / Nhân viên'],
                            ['9', 'MOD_DOCX', 'Xuất Hóa Đơn DOCX', 'Sinh tự động file hóa đơn bán lẻ định dạng Microsoft Word (.docx) chuẩn hóa kế toán OpenXML.', 'Khách / Kế toán'],
                            ['10', 'MOD_ADMIN', 'Quản trị Dashboard', 'Thống kê doanh thu PnL, quản lý người dùng, duyệt đơn hàng, kiểm soát tồn kho kho bãi.', 'Quản trị viên (Admin)']
                        ],
                        [7, 15, 23, 40, 15]
                    ),

                    createHeading2('1.4. Môi trường triển khai & Minh chứng Build hoàn chỉnh ứng dụng'),
                    createParagraph('Hệ thống được đóng gói và cấu hình theo chuẩn Maven Web Application (WAR) với các thông số kỹ thuật đã được biên dịch thành công:'),
                    createBullet('Oracle JDK 21 (LTS) — Hỗ trợ Pattern Matching và Virtual Threads hiện đại.', 'Nền tảng Java:'),
                    createBullet('Jakarta Servlet 6.0, Jakarta JSP 3.1, JSTL 3.0 chạy trên nền Tomcat 10.1+.', 'Chuẩn Web Server:'),
                    createBullet('HikariCP 5.1.0 kết nối Microsoft SQL Server 2022 qua mssql-jdbc 13.4.0.', 'Kết nối CSDL:'),
                    createBullet('Apache Maven 3.9.9 với maven-compiler-plugin (Java 21) và maven-surefire-plugin (3.2.5).', 'Build Tool:'),
                    createParagraph('Minh chứng cấu hình pom.xml cốt lõi của dự án:'),
                    ...createCodeBlock([
                        '<properties>',
                        '    <maven.compiler.release>21</maven.compiler.release>',
                        '    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>',
                        '</properties>',
                        '<dependencies>',
                        '    <dependency>',
                        '        <groupId>jakarta.servlet</groupId>',
                        '        <artifactId>jakarta.servlet-api</artifactId>',
                        '        <version>6.0.0</version>',
                        '        <scope>provided</scope>',
                        '    </dependency>',
                        '    <dependency>',
                        '        <groupId>org.junit.jupiter</groupId>',
                        '        <artifactId>junit-jupiter</artifactId>',
                        '        <version>5.10.2</version>',
                        '        <scope>test</scope>',
                        '    </dependency>',
                        '    <dependency>',
                        '        <groupId>com.zaxxer</groupId>',
                        '        <artifactId>HikariCP</artifactId>',
                        '        <version>5.1.0</version>',
                        '    </dependency>',
                        '</dependencies>'
                    ]),

                    new Paragraph({ children: [new PageBreak()] }),

                    // ==========================================
                    // PHẦN 2: Y2 — THIẾT KẾ TEST CASE VÀ TÀI LIỆU
                    // ==========================================
                    createHeading1('PHẦN 2: Y2 — THIẾT KẾ TEST PLAN VÀ BỘ TEST CASE CHI TIẾT'),
                    
                    createHeading2('2.1. Test Plan ngắn gọn Giai đoạn 1'),
                    createParagraph('Test Plan được xây dựng nhằm định hướng toàn bộ hoạt động kiểm thử tự động cho các phương thức xử lý trong Controller & Service của dự án:'),
                    createBullet('Xác minh tính đúng đắn của logic tiếp nhận dữ liệu từ request, kiểm tra validation, tính toán tài chính, bảo mật thông tin và xử lý các giá trị biên của hệ thống.', 'Mục tiêu kiểm thử:'),
                    createBullet('Các phương thức trong RegisterServlet, LoginServlet, CartServlet, CartItem, OrderService, DichVuDanCuoc, PasswordUtil, ValidationUtils.', 'Phạm vi In-Scope (GD1):'),
                    createBullet('Kiểm thử giao diện E2E bằng Selenium WebDriver (thực hiện ở Giai đoạn 2 - Y4), Kiểm thử hiệu năng tải và Pipeline CI/CD (thực hiện ở Giai đoạn 2 - Y5).', 'Phạm vi Out-of-Scope:'),
                    createBullet('100% test cases trong Test Suite phải đạt trạng thái PASS; 0 lỗi biên dịch; 0 ngoại lệ ngoài mong đợi.', 'Tiêu chí nghiệm thu (Pass/Fail Criteria):'),
                    createBullet('JUnit 5 Jupiter (5.10.2), Maven Surefire Plugin (3.2.5), Java 21, Mocking độc lập không phụ thuộc DB ngoài.', 'Môi trường kiểm thử:'),

                    createHeading2('2.2. Các kỹ thuật thiết kế Test Case áp dụng trong dự án'),
                    createParagraph('Nhằm đảm bảo bộ kiểm thử có độ bao phủ tối ưu và phát hiện sớm các lỗi tiềm ẩn, 4 kỹ thuật thiết kế kiểm thử hộp đen chuẩn quốc tế đã được áp dụng:'),
                    
                    createHeading3('a) Kỹ thuật Phân vùng tương đương (Equivalence Partitioning - EP)'),
                    createParagraph('Chia miền dữ liệu đầu vào thành các phân vùng tương đương hợp lệ (Valid Partitions) và không hợp lệ (Invalid Partitions). Chỉ cần kiểm thử một đại diện của mỗi phân vùng để suy ra hành vi của toàn phân vùng:'),
                    createBullet('Email hợp lệ chuẩn RFC (VD: user@domain.com, name+tag@edu.vn) vs Không hợp lệ (thiếu @, thiếu tên miền, chứa khoảng trắng).', 'Ứng dụng trong Register:'),
                    createBullet('Mật khẩu hợp lệ (>=8 ký tự, có chữ và số) vs Không hợp lệ (<8 ký tự, toàn chữ, toàn số).', 'Ứng dụng trong Password:'),

                    createHeading3('b) Kỹ thuật Phân tích giá trị biên (Boundary Value Analysis - BVA)'),
                    createParagraph('Tập trung kiểm thử tại các giá trị biên của miền dữ liệu [Min-, Min, Min+, Max-, Max, Max+], nơi có xác suất phát sinh lỗi logic cao nhất:'),
                    createBullet('Biên 18 tuổi (Vừa tròn 18 tuổi -> Cho phép; 17 tuổi -> Từ chối; Null ngày sinh -> Từ chối).', 'Biên độ tuổi thành viên:'),
                    createBullet('Biên số lượng giỏ hàng (Min = 1, Max = 99; Dưới biên = 0; Vượt biên = 100; Âm = -1).', 'Biên số lượng đặt hàng:'),
                    createBullet('Quy chuẩn BWF lực căng cước đan vợt (Min = 8.0kg, Max = 14.5kg; 7.9kg dưới ngưỡng; 14.6kg nguy cơ sập khung).', 'Biên lực căng cước đan vợt:'),

                    createHeading3('c) Kỹ thuật Bảng quyết định (Decision Table Testing)'),
                    createParagraph('Áp dụng cho các chức năng có nhiều điều kiện kết hợp phức tạp dẫn tới các hành động nghiệp vụ khác nhau:'),
                    createBullet('Trường tùy chọn vs Trường bắt buộc; Độ dài 9 số (CMND) vs 12 số (CCCD) vs Chứa chữ cái/ký tự đặc biệt.', 'Bảng quyết định CCCD:'),
                    createBullet('Loại giảm giá (% vs Số tiền mặt); Giá trị giảm nhỏ hơn tổng đơn vs Giá trị giảm vượt quá tổng đơn (hệ thống tự động chặn sàn 0đ, không bao giờ âm).', 'Bảng quyết định Voucher:'),

                    createHeading3('d) Kỹ thuật Chuyển trạng thái (State Transition Testing)'),
                    createParagraph('Kiểm soát vòng đời đơn hàng: Mới tạo (PENDING) -> Đã thanh toán (PAID) -> Đang đan vợt (STRINGING) -> Hoàn tất (DELIVERED) hoặc Hủy (CANCELLED).'),

                    createHeading2('2.3. Bảng ma trận 18 Test Cases chi tiết (Chi tiết chuẩn IEEE 829)'),
                    createParagraph('Bảng tổng hợp chi tiết bộ 18 test cases thiết kế cho các Controller & Service trọng yếu:'),

                    createStyledTable(
                        ['Test Case ID', 'Module / Chức Năng', 'Kỹ Thuật', 'Mô Tả Kịch Bản Kiểm Thử', 'Dữ Liệu Đầu Vào', 'Kết Quả Mong Đợi', 'Kết Quả Thực Tế', 'Trạng Thái'],
                        [
                            ['TC_AUTH_01', 'Register Controller', 'Happy Path', 'Xác thực dữ liệu đăng ký hợp lệ đầy đủ', 'email="khachhang.smash@badminton.vn", pass="SecurePass2026@", phone="0987654321"', 'Tất cả hàm validation trả về true, sẵn sàng lưu DB', 'Xác thực hợp lệ 100%', 'PASS'],
                            ['TC_AUTH_02', 'Register Controller', 'BVA', 'Kiểm tra biên độ tuổi đủ 18 tuổi (vừa tròn 18)', 'ngaySinh = LocalDate.now().minusYears(18)', 'isDu18Tuoi() == true', 'Chấp thuận đăng ký', 'PASS'],
                            ['TC_AUTH_03', 'Register Controller', 'BVA', 'Kiểm tra vị thành niên 17 tuổi đăng ký', 'ngaySinh = LocalDate.now().minusYears(17)', 'isDu18Tuoi() == false', 'Từ chối đăng ký thành viên', 'PASS'],
                            ['TC_AUTH_04', 'Register Controller', 'BVA', 'Kiểm tra trường ngày sinh bị để null', 'ngaySinh = null', 'isDu18Tuoi() == false', 'Báo lỗi thiếu ngày sinh', 'PASS'],
                            ['TC_AUTH_05', 'Register Controller', 'EP (Valid)', 'Phân vùng tương đương Email hợp lệ thông thường', 'email = "user@gmail.com"', 'isValidEmail() == true', 'Email hợp lệ', 'PASS'],
                            ['TC_AUTH_06', 'Register Controller', 'EP (Valid)', 'Email tên miền giáo dục FPT Polytechnic', 'email = "vvd.badminton@poly.edu.vn"', 'isValidEmail() == true', 'Email hợp lệ', 'PASS'],
                            ['TC_AUTH_07', 'Register Controller', 'EP (Valid)', 'Email có dấu cộng và tag phân luồng', 'email = "customer.vip+order@smash.vn"', 'isValidEmail() == true', 'Email hợp lệ', 'PASS'],
                            ['TC_AUTH_08', 'Register Controller', 'EP (Invalid)', 'Email không có ký tự @ và tên miền', 'email = "invalid-email"', 'isValidEmail() == false', 'Bị từ chối định dạng', 'PASS'],
                            ['TC_AUTH_09', 'Register Controller', 'EP (Invalid)', 'Email rỗng hoặc chứa khoảng trắng', 'email = "spaces in@mail.com"', 'isValidEmail() == false', 'Bị từ chối định dạng', 'PASS'],
                            ['TC_AUTH_10', 'Register Controller', 'Decision Table', 'CCCD hợp lệ dạng 12 chữ số gắn chip', 'cccd = "001202009999"', 'isValidCCCD() == true', 'CCCD hợp lệ', 'PASS'],
                            ['TC_AUTH_11', 'Register Controller', 'Decision Table', 'CCCD sai định dạng do chứa chữ cái', 'cccd = "00120200ABCD"', 'isValidCCCD() == false', 'Báo lỗi định dạng CCCD', 'PASS'],
                            ['TC_SEC_01', 'Password Security', 'Cryptographic', 'Tạo muối 32 hex chars và băm PBKDF2 chuẩn NIST', 'rawPassword = "SmashBadminton#2026"', 'Salt 32 chars, Hash bắt đầu bằng "PBKDF2$210000$"', 'Tạo hash PBKDF2 chuẩn xác', 'PASS'],
                            ['TC_SEC_02', 'Password Security', 'Equivalence', 'Đối soát mật khẩu đúng và sai', 'rawPass đúng vs "WrongPassword123"', 'Verify đúng -> true, verify sai -> false', 'Phân biệt chính xác mật khẩu', 'PASS'],
                            ['TC_SEC_03', 'Filter & Controller', 'XSS Sanitization', 'Làm sạch chuỗi chứa thẻ script nguy hiểm', 'input = "<script>alert(1)</script>"', 'Mã hóa thành "&lt;script&gt;...", an toàn', 'Chặn đứng XSS script', 'PASS'],
                            ['TC_CART_01', 'Cart Controller', 'Calculation', 'Tính tiền sản phẩm bằng BigDecimal không sai số', 'sp: 4,350,000đ, số lượng = 3', 'item.getTotalPrice() == 13,050,000.00đ', 'Tính chính xác 13,050,000 VNĐ', 'PASS'],
                            ['TC_CART_02', 'Cart Controller', 'BVA', 'Kiểm tra biên số lượng mua hàng (1 đến 99)', 'soLuong = 1 (Min), 99 (Max), 100 (Vượt)', '1 và 99 hợp lệ; 0, 100, -1 không hợp lệ', 'Kiểm soát biên chuẩn xác', 'PASS'],
                            ['TC_CART_03', 'Cart Controller', 'Calculation', 'Tính tổng tiền giỏ hàng đa mặt hàng', '3 món: (3.5tr*2) + (850k*1) + (120k*5)', 'Grand Total == 8,450,000.00đ', 'Tổng tiền khớp 8,450,000đ', 'PASS'],
                            ['TC_SERV_01', 'Technician Service', 'BVA', 'Kiểm định biên lực căng cước đan vợt BWF', '8.0kg (Min), 14.5kg (Max), 7.9kg, 14.6kg', '8.0kg & 14.5kg hợp lệ; 7.9kg & 14.6kg bị từ chối', 'Đảm bảo an toàn khung vợt', 'PASS']
                        ],
                        [10, 14, 11, 20, 18, 15, 12]
                    ),

                    createHeading2('2.4. Minh chứng ứng dụng Gen AI & Kỹ thuật RAG (Theo yêu cầu Y6)'),
                    createParagraph('Theo yêu cầu bắt buộc của môn học (Y6), sinh viên ghi chép đầy đủ các bước ứng dụng Gen AI kết hợp kỹ thuật RAG (Retrieval-Augmented Generation) để thiết kế Test Plan và Test Cases:'),

                    createHeading3('Bước 1: Prompt RAG — Nạp tài liệu kiến thức nghiệp vụ (Business Rules Context Injection)'),
                    ...createCodeBlock([
                        '[RAG CONTEXT - BUSINESS RULES SMASH BADMINTON SHOP 2026]',
                        '- Ngôn ngữ & Nền tảng: Java 21, Jakarta Servlet 6.0, Microsoft SQL Server.',
                        '- Quy tắc Người Dùng: Thành viên đăng ký bắt buộc phải đủ 18 tuổi (tính theo năm sinh so với năm hiện tại).',
                        '- Định dạng CCCD: Không bắt buộc, nhưng nếu nhập phải đúng 9 hoặc 12 chữ số.',
                        '- Quy tắc Mật khẩu: Mã hóa PBKDF2-HMAC-SHA256, muối 32 ký tự hex, 210,000 iterations.',
                        '- Quy tắc Giỏ hàng: Số lượng mua mỗi món từ 1 đến 99 sản phẩm. Mọi tính toán tiền tệ PHẢI dùng BigDecimal để tránh lỗi làm tròn IEEE 754.',
                        '- Quy tắc Căng cước đan vợt: Lực căng từ 8.0kg đến 14.5kg theo tiêu chuẩn quốc tế BWF.',
                        '',
                        '[PROMPT YÊU CẦU GEN AI]:',
                        'Dựa trên toàn bộ Business Rules phía trên, hãy sử dụng kỹ thuật Phân vùng tương đương (EP), Phân tích giá trị biên (BVA) và Bảng quyết định (Decision Table) để tạo Test Plan ngắn gọn và bộ Test Case chi tiết cho Controller của hệ thống.'
                    ]),

                    createHeading3('Bước 2: Bản thô (Raw Output) do Gen AI sinh ra ban đầu'),
                    createParagraph('Phiên bản thô do AI sinh ra ban đầu đã xác định được các kịch bản kiểm thử, nhưng còn tồn tại các khiếm khuyết kỹ thuật:'),
                    createBullet('AI đề xuất dùng kiểu dữ liệu float/double trong Java để tính tiền đơn hàng (VD: double total = price * quantity;), điều này vi phạm nghiêm trọng chuẩn mực phần mềm tài chính kế toán do sai số dấu phẩy động.', 'Lỗi 1 (Sai lệch tài chính):'),
                    createBullet('AI đề xuất so sánh trực tiếp ngày tháng mà không tính toán đúng trường Calendar của CSDL NguoiDung.java.', 'Lỗi 2 (Ngữ cảnh Domain):'),
                    createBullet('AI chưa gom nhóm các module theo cấu trúc @Nested của JUnit 5 mà viết phẳng rải rác.', 'Lỗi 3 (Kiến trúc mã nguồn):'),

                    createHeading3('Bước 3: Bản hiệu chỉnh hoàn thiện bởi Kỹ sư QA (Refactored Version)'),
                    createParagraph('Dưới sự rà soát của kỹ sư QA Antigravity Pro, các vấn đề đã được khắc phục hoàn toàn:'),
                    createBullet('Chuyển đổi 100% phép toán giỏ hàng sang BigDecimal.multiply() và BigDecimal.add(), khẳng định tính chính xác 100% đến từng xu lẻ.', '1. Chuẩn hóa BigDecimal:'),
                    createBullet('Áp dụng NguoiDung.isDu18Tuoi() và các hằng số BWF chuẩn xác trong DichVuDanCuoc.', '2. Chuẩn hóa Domain Model:'),
                    createBullet('Thiết kế lớp SOF309_AssignmentGD1_ControllerTestSuite với 4 phân lớp @Nested chuyên nghiệp, phân tách rạch ròi 4 module nghiệp vụ.', '3. Cấu trúc JUnit 5 @Nested:'),

                    new Paragraph({ children: [new PageBreak()] }),

                    // ==========================================
                    // PHẦN 3: Y3 — CÀI ĐẶT JUNIT VÀ VIẾT TEST SCRIPT
                    // ==========================================
                    createHeading1('PHẦN 3: Y3 — CÀI ĐẶT CẤU HÌNH JUNIT 5, VIẾT TEST SCRIPT VÀ THỰC THI KIỂM THỬ'),

                    createHeading2('3.1. Cài đặt và cấu hình JUnit 5 + Selenium WebDriver trong Maven'),
                    createParagraph('Hệ thống sử dụng JUnit 5 Jupiter (5.10.2), Selenium Java (4.27.0) và WebDriverManager (5.9.2), được cấu hình trong file pom.xml với tham số ${selenium.exclude} giúp tách biệt các bài unit test nhanh khi chạy CI và kích hoạt kiểm thử trình duyệt UI khi truyền -Dselenium.exclude=none:'),
                    ...createCodeBlock([
                        '<properties>',
                        '    <maven.compiler.release>21</maven.compiler.release>',
                        '    <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>',
                        '    <selenium.exclude>**/selenium/**</selenium.exclude>',
                        '</properties>',
                        '',
                        '<!-- JUnit 5, Selenium WebDriver 4 & WebDriverManager -->',
                        '<dependency>',
                        '    <groupId>org.junit.jupiter</groupId>',
                        '    <artifactId>junit-jupiter</artifactId>',
                        '    <version>5.10.2</version>',
                        '    <scope>test</scope>',
                        '</dependency>',
                        '<dependency>',
                        '    <groupId>org.seleniumhq.selenium</groupId>',
                        '    <artifactId>selenium-java</artifactId>',
                        '    <version>4.27.0</version>',
                        '    <scope>test</scope>',
                        '</dependency>',
                        '<dependency>',
                        '    <groupId>io.github.bonigarcia</groupId>',
                        '    <artifactId>webdrivermanager</artifactId>',
                        '    <version>5.9.2</version>',
                        '    <scope>test</scope>',
                        '</dependency>',
                        '',
                        '<!-- Maven Surefire Plugin cấu hình lọc Selenium theo profile/property -->',
                        '<plugin>',
                        '    <groupId>org.apache.maven.plugins</groupId>',
                        '    <artifactId>maven-surefire-plugin</artifactId>',
                        '    <version>3.2.5</version>',
                        '    <configuration>',
                        '        <useModulePath>false</useModulePath>',
                        '        <excludes>',
                        '            <exclude>${selenium.exclude}</exclude>',
                        '        </excludes>',
                        '    </configuration>',
                        '</plugin>'
                    ]),

                    createHeading2('3.2. Mã nguồn Test Script JUnit 5 hoàn chỉnh 100%'),
                    createParagraph('Lớp kiểm thử được tạo tại đường dẫn src/test/java/com/javaweb/test/SOF309_AssignmentGD1_ControllerTestSuite.java với cấu trúc phân nhóm rõ ràng:'),
                    ...createCodeBlock([
                        'package com.javaweb.test;',
                        '',
                        'import com.javaweb.model.*;',
                        'import com.javaweb.utils.*;',
                        'import org.junit.jupiter.api.*;',
                        'import org.junit.jupiter.params.ParameterizedTest;',
                        'import org.junit.jupiter.params.provider.ValueSource;',
                        'import java.math.BigDecimal;',
                        'import java.sql.Date;',
                        'import java.time.LocalDate;',
                        'import java.util.*;',
                        'import static org.junit.jupiter.api.Assertions.*;',
                        '',
                        '@DisplayName("SOF309 Assignment GD1 - Controller & Business Logic Master Test Suite")',
                        'public class SOF309_AssignmentGD1_ControllerTestSuite {',
                        '',
                        '    @Nested',
                        '    @DisplayName("Module 1: Authentication & User Registration Controller Logic")',
                        '    class UserRegistrationControllerTests {',
                        '        @Test',
                        '        @DisplayName("TC_AUTH_01: Xác thực dữ liệu đăng ký hợp lệ đầy đủ (Happy Path)")',
                        '        void testRegisterValidUserHappyPath() {',
                        '            assertTrue(ValidationUtils.isValidEmail("khachhang.smash@badminton.vn"));',
                        '            assertTrue(ValidationUtils.isValidPhone("0987654321"));',
                        '            assertTrue(ValidationUtils.isValidPassword("SecurePass2026@"));',
                        '            assertTrue(ValidationUtils.isPasswordMatch("SecurePass2026@", "SecurePass2026@"));',
                        '            assertTrue(ValidationUtils.isValidFullName("Nguyễn Văn Cầu Lông"));',
                        '            assertTrue(ValidationUtils.isValidCCCD("001202008888"));',
                        '        }',
                        '        // ... các test cases EP, BVA, Decision Table khác ...',
                        '    }',
                        '}'
                    ]),

                    createHeading2('3.3. Kết quả thực thi kiểm thử tự động (Execution Report)'),
                    createParagraph('Toàn bộ Test Suite đã được kích hoạt và thực thi độc lập thông qua Maven Surefire. Dưới đây là trích xuất log thực tế từ Terminal của hệ thống:'),
                    ...createCodeBlock([
                        '[INFO] -------------------------------------------------------',
                        '[INFO]  T E S T S',
                        '[INFO] -------------------------------------------------------',
                        '[INFO] Running com.javaweb.test.SOF309_AssignmentGD1_ControllerTestSuite',
                        '[INFO] Running com.javaweb.test.SOF309_AssignmentGD1_ControllerTestSuite$TechnicianServiceBvaTests',
                        '[INFO] Tests run: 1, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.100 s',
                        '[INFO] Running com.javaweb.test.SOF309_AssignmentGD1_ControllerTestSuite$CartPricingControllerTests',
                        '[INFO] Tests run: 4, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.049 s',
                        '[INFO] Running com.javaweb.test.SOF309_AssignmentGD1_ControllerTestSuite$PasswordSecurityControllerTests',
                        '[INFO] Tests run: 2, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.603 s',
                        '[INFO] Running com.javaweb.test.SOF309_AssignmentGD1_ControllerTestSuite$UserRegistrationControllerTests',
                        '[INFO] Tests run: 11, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 0.118 s',
                        '[INFO]',
                        '[INFO] Results:',
                        '[INFO]',
                        '[INFO] Tests run: 18, Failures: 0, Errors: 0, Skipped: 0',
                        '[INFO]',
                        '[INFO] ------------------------------------------------------------------------',
                        '[INFO] BUILD SUCCESS',
                        '[INFO] ------------------------------------------------------------------------',
                        '[INFO] Total time:  11.898 s'
                    ]),

                    createHeading2('3.4. Kết quả toàn bộ hệ thống kiểm thử JUnit 5 (485 Tests & Nhóm Smoke 24 Tests)'),
                    createParagraph('Ngoài 18 test cases trọng tâm trong SOF309_AssignmentGD1_ControllerTestSuite, toàn bộ dự án còn sở hữu bộ kiểm thử hồi quy và tích hợp gồm 80+ lớp kiểm thử (tổng cộng 485 tests) và nhóm kiểm thử nhanh @Tag("smoke") phục vụ CI/CD:'),
                    ...createCodeBlock([
                        '$ mvn test',
                        '[INFO] Tests run: 485, Failures: 0, Errors: 0, Skipped: 0',
                        '[INFO] BUILD SUCCESS — Total time: 28.926 s',
                        '',
                        '$ mvn test -Dgroups=smoke',
                        '[INFO] Running com.javaweb.test.ModularJavaScriptAndVisualFilterVerificationTest',
                        '[INFO] Tests run: 6, Failures: 0, Errors: 0, Skipped: 0',
                        '[INFO] Running com.javaweb.test.SOF309_AssignmentGD1_ControllerTestSuite',
                        '[INFO] Tests run: 18, Failures: 0, Errors: 0, Skipped: 0',
                        '[INFO] Tests run: 24, Failures: 0, Errors: 0, Skipped: 0',
                        '[INFO] BUILD SUCCESS — Total time: 13.033 s'
                    ]),
                    createStyledTable(
                        ['Phạm Vi Kiểm Thử JUnit 5', 'Số Lượng Test', 'Passed', 'Failed', 'Errors', 'Pass Rate', 'Thời Gian Chạy'],
                        [
                            ['1. SOF309_AssignmentGD1_ControllerTestSuite (@Tag smoke)', '18', '18', '0', '0', '100%', '0.870s'],
                            ['2. ModularJavaScriptAndVisualFilterVerificationTest (@Tag smoke)', '6', '6', '0', '0', '100%', '0.223s'],
                            ['   -> Tổng nhóm Smoke (-Dgroups=smoke)', '24', '24', '0', '0', '100%', '13.033s'],
                            ['3. Toàn bộ bộ kiểm thử Unit & Integration (mvn test)', '485', '485', '0', '0', '100%', '28.926s']
                        ],
                        [38, 11, 9, 9, 9, 11, 13]
                    ),

                    createParagraph('Kết quả cho thấy: Toàn bộ 485 test cases JUnit 5 và 24 test cases thuộc nhóm @Tag("smoke") đều đạt trạng thái BUILD SUCCESS 100%, không có bất kỳ lỗi biên dịch hay sai lệch logic nào.'),

                    new Paragraph({ children: [new PageBreak()] }),

                    // ==========================================
                    // PHẦN 4: Y4 — KIỂM THỬ TỰ ĐỘNG UI VỚI SELENIUM WEBDRIVER (POM)
                    // ==========================================
                    createHeading1('PHẦN 4: Y4 — KIỂM THỬ GIAO DIỆN TỰ ĐỘNG VỚI SELENIUM WEBDRIVER 4 (POM)'),

                    createHeading2('4.1. Kiến trúc Page Object Model (POM) & Lớp nền BaseTest'),
                    createParagraph('Toàn bộ mã nguồn kiểm thử giao diện E2E được đặt tại gói src/test/java/com/javaweb/selenium/ và thiết kế chặt chẽ theo chuẩn Page Object Model (POM) nhằm tách biệt hoàn toàn UI Locators khỏi kịch bản kiểm thử:'),
                    createBullet('Tự động tải ChromeDriver tương ứng phiên bản Chrome (159.0.8154.59) bằng WebDriverManager, hỗ trợ chạy headless mặc định (-Dheadless=true) hoặc hiển thị cửa sổ trình duyệt (-Dheadless=false), tích hợp Extension AfterTestExecutionCallback tự động chụp ảnh màn hình lỗi lưu vào target/screenshots/.', '1. BaseTest.java:'),
                    createBullet('Tập trung toàn bộ URL chuẩn (/login, /register, /admin/products, /home), tài khoản hợp lệ, thông báo lỗi thực tế từ Servlet và @MethodSource cung cấp dữ liệu tham số hóa (@ParameterizedTest).', '2. TestData.java:'),
                    createBullet('Mô hình hóa trang Đăng nhập (/login) và hành động Đăng xuất đa giao diện Client Dropdown / Admin Navbar (xử lý Bootstrap Confirm Modal #globalConfirmModal).', '3. LoginPage.java & LoginTest.java (20 tests):'),
                    createBullet('Mô hình hóa trang Đăng ký (/register) bao gồm xử lý chọn địa giới hành chính liên hoàn 3 cấp (VietnamAddress), ngày sinh >= 18 tuổi, và dọn dẹp tài khoản thử nghiệm khỏi SQL Server ở @AfterEach.', '4. RegisterPage.java & RegisterTest.java (7 tests):'),
                    createBullet('Mô hình hóa trang Quản lý Sản phẩm Admin (/admin/products) bao phủ trọn vẹn quy trình CRUD (Read, Create, Search/Filter, Update, Soft Delete qua Bootstrap Confirm Modal) kèm @BeforeAll/@AfterAll dọn sạch dữ liệu thử nghiệm.', '5. AdminProductPage.java & AdminProductCrudTest.java (5 tests):'),

                    createHeading2('4.2. Trích đoạn mã nguồn Page Object Model (RegisterPage & AdminProductPage)'),
                    ...createCodeBlock([
                        '// Trích đoạn RegisterPage.java — Xử lý chọn địa giới hành chính 3 cấp & ngày sinh chuẩn ISO',
                        'public void enterDob(String isoDate) {',
                        '    WebElement el = wait.until(ExpectedConditions.visibilityOfElementLocated(dobInput));',
                        '    ((JavascriptExecutor) driver).executeScript(',
                        '        "arguments[0].value = arguments[1];" +',
                        '        "arguments[0].dispatchEvent(new Event(\'input\', {bubbles: true}));" +',
                        '        "arguments[0].dispatchEvent(new Event(\'change\', {bubbles: true}));", el, isoDate);',
                        '}',
                        'public void selectAddress(String provinceName, String street) {',
                        '    WebElement provEl = wait.until(ExpectedConditions.visibilityOfElementLocated(provinceSelect));',
                        '    wait.until(d -> new Select(provEl).getOptions().size() > 1);',
                        '    new Select(provEl).selectByVisibleText(provinceName);',
                        '    WebElement distEl = wait.until(ExpectedConditions.elementToBeClickable(districtSelect));',
                        '    new Select(distEl).selectByIndex(1);',
                        '    WebElement wardEl = wait.until(ExpectedConditions.elementToBeClickable(wardSelect));',
                        '    new Select(wardEl).selectByIndex(1);',
                        '    driver.findElement(streetInput).sendKeys(street);',
                        '}',
                        '',
                        '// Trích đoạn AdminProductPage.java — Scroll chính xác & Xác nhận Bootstrap Confirm Modal',
                        'public void deactivateProduct(String productName) {',
                        '    By rowLocator = By.cssSelector("tr[data-product-name=\'" + productName + "\']");',
                        '    WebElement row = wait.until(ExpectedConditions.visibilityOfElementLocated(rowLocator));',
                        '    WebElement delBtn = row.findElement(By.cssSelector("form button.btn-outline-danger[type=\'submit\']"));',
                        '    scrollAndClick(delBtn);',
                        '    WebElement okBtn = wait.until(ExpectedConditions.elementToBeClickable(confirmModalSubmitBtn));',
                        '    okBtn.click();',
                        '    wait.until(ExpectedConditions.stalenessOf(row));',
                        '    wait.until(ExpectedConditions.visibilityOfElementLocated(productTable));',
                        '}'
                    ]),

                    createHeading2('4.3. Ma trận Test Case Tự động hóa Selenium UI (32 Cases Thực Thi)'),
                    createStyledTable(
                        ['Mã TC', 'Luồng Nghiệp Vụ', 'Mô Tả Kịch Bản Kiểm Thử Selenium', 'Kết Quả Mong Đợi', 'Trạng Thái'],
                        [
                            ['TC_LOGIN_01..04', 'Đăng nhập (UI)', 'Kiểm tra tải trang /login, tiêu đề, ô nhập liệu và submit button', 'Form hiển thị đúng chuẩn, sẵn sàng nhập liệu', 'PASS'],
                            ['TC_LOGIN_05..07', 'Đăng nhập (Happy Path)', 'Đăng nhập thành công bằng Email Customer, Username Customer và Admin Master', 'Customer vào /home, Admin vào /admin/dashboard', 'PASS'],
                            ['TC_LOGIN_08..10', 'Đăng nhập & Bảo mật', 'Kiểm tra returnUrl redirect, nút Đăng xuất Client/Admin và chặn truy cập Secure Area sau Logout', 'Logout về /home, truy cập lại /admin/dashboard bị chặn về /login', 'PASS'],
                            ['TC_LOGIN_11..12', 'Đăng nhập (Parameterized)', '8 trường hợp Email sai định dạng, Username chứa ký tự đặc biệt/ngắn, sai mật khẩu', 'Hiển thị chính xác thông báo lỗi từ LoginServlet', 'PASS'],
                            ['TC_LOGIN_13..16', 'Đăng nhập (Validation & V2)', 'Kiểm tra bỏ trống Username/Password (HTML5 required) và chuyển đổi giao diện V2 Cyber', 'Trình duyệt chặn submit rỗng; /v2/login hiển thị hợp lệ', 'PASS'],
                            ['TC_REG_01..03', 'Đăng ký (Form & Validate)', 'Tải trang /register, bỏ trống Họ tên và nhập Email sai định dạng', 'Server trả alert lỗi tương ứng, giữ nguyên tại /register', 'PASS'],
                            ['TC_REG_04..06', 'Đăng ký (Logic & BVA 18+)', 'Mật khẩu xác nhận không khớp, vị thành niên (<18 tuổi), Email đã tồn tại DB', 'Hiển thị cảnh báo không khớp / alert 18+ / từ chối trùng Email', 'PASS'],
                            ['TC_REG_07', 'Đăng ký (Happy Path)', 'Điền đầy đủ họ tên, SĐT, Email, CCCD, DOB 2000-05-20, địa chỉ 3 cấp -> Submit', 'Auto-login và chuyển về /home?register=success; @AfterEach dọn DB', 'PASS'],
                            ['TC_CRUD_01', 'CRUD Sản Phẩm (Read)', 'Admin đăng nhập và mở danh sách /admin/products', 'Bảng #productTable hiển thị đầy đủ sản phẩm từ DB', 'PASS'],
                            ['TC_CRUD_02..03', 'CRUD Sản Phẩm (Create/Search)', 'Thêm mới sản phẩm từ form multipart và lọc tìm kiếm theo tên trong bảng', 'Sản phẩm mới xuất hiện với đúng tồn kho và trạng thái Active', 'PASS'],
                            ['TC_CRUD_04', 'CRUD Sản Phẩm (Update)', 'Mở form Edit, cập nhật tên sản phẩm, giá 2.850.000đ và tồn kho = 25', 'Bảng hiển thị tên mới và số lượng tồn 25', 'PASS'],
                            ['TC_CRUD_05', 'CRUD Sản Phẩm (Delete)', 'Nhấn nút Ngừng bán và xác nhận trên Bootstrap Modal (#globalConfirmSubmitBtn)', 'Trạng thái dòng chuyển sang Inactive; @AfterAll dọn DB', 'PASS']
                        ],
                        [14, 18, 36, 22, 10]
                    ),

                    createHeading2('4.4. Kết quả thực thi Selenium WebDriver trên Tomcat 10.1.43 & Chrome 159'),
                    createParagraph('Lệnh thực thi thực tế đối chiếu trực tiếp với ứng dụng đang chạy tại http://localhost:8080/badmintonshop.vn (Headless Chrome 159):'),
                    ...createCodeBlock([
                        '$ mvn test "-Dtest=LoginTest,RegisterTest,AdminProductCrudTest" "-Dselenium.exclude=none" "-Dheadless=true"',
                        '[INFO] Running com.javaweb.selenium.AdminProductCrudTest',
                        '[INFO] Tests run: 5, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 43.07 s -- in com.javaweb.selenium.AdminProductCrudTest',
                        '[INFO] Running com.javaweb.selenium.LoginTest',
                        '[INFO] Tests run: 20, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 73.46 s -- in com.javaweb.selenium.LoginTest',
                        '[INFO] Running com.javaweb.selenium.RegisterTest',
                        '[INFO] Tests run: 7, Failures: 0, Errors: 0, Skipped: 0, Time elapsed: 38.08 s -- in com.javaweb.selenium.RegisterTest',
                        '[INFO]',
                        '[INFO] Results:',
                        '[INFO] Tests run: 32, Failures: 0, Errors: 0, Skipped: 0',
                        '[INFO] BUILD SUCCESS — Total time: 02:43 min'
                    ]),
                    createStyledTable(
                        ['Lớp Kiểm Thử Selenium POM', 'Số lượng Test', 'Passed', 'Failed', 'Errors', 'Pass Rate', 'Thời Gian'],
                        [
                            ['com.javaweb.selenium.LoginTest', '20', '20', '0', '0', '100%', '73.46 s'],
                            ['com.javaweb.selenium.RegisterTest', '7', '7', '0', '0', '100%', '38.08 s'],
                            ['com.javaweb.selenium.AdminProductCrudTest', '5', '5', '0', '0', '100%', '43.07 s'],
                            ['TỔNG CỘNG SELENIUM UI SUITE (Y4)', '32', '32', '0', '0', '100%', '02:43 min']
                        ],
                        [38, 12, 9, 9, 9, 11, 12]
                    ),

                    new Paragraph({ children: [new PageBreak()] }),

                    // ==========================================
                    // PHẦN 5: Y5 — TÍCH HỢP CI/CD GITHUB ACTIONS
                    // ==========================================
                    createHeading1('PHẦN 5: Y5 — TÍCH HỢP CI/CD VỚI GITHUB ACTIONS & BÁO CÁO ARTIFACT'),

                    createHeading2('5.1. Cấu hình GitHub Actions Workflow (.github/workflows/maven-test.yml)'),
                    createParagraph('Hệ thống CI/CD được khai báo tại .github/workflows/maven-test.yml theo đúng yêu cầu Y5: tự động kích hoạt mỗi khi push hoặc tạo pull_request lên nhánh main/master, thiết lập môi trường JDK 21 (Temurin) với cache Maven, thực thi nhóm Smoke Test (@Tag("smoke")) không phụ thuộc DB ngoài và tự động lưu trữ báo cáo Surefire lên GitHub Artifacts:'),
                    ...createCodeBlock([
                        'name: SOF309 Java CI - Maven & JUnit 5',
                        '',
                        'on:',
                        '  push:',
                        '    branches: [ main, master ]',
                        '  pull_request:',
                        '    branches: [ main, master ]',
                        '  workflow_dispatch:',
                        '',
                        'jobs:',
                        '  build-and-test:',
                        '    name: Build & Run JUnit 5 Smoke Suite',
                        '    runs-on: ubuntu-latest',
                        '',
                        '    steps:',
                        '      - name: Checkout source code',
                        '        uses: actions/checkout@v4',
                        '',
                        '      - name: Set up JDK 21 (Temurin)',
                        '        uses: actions/setup-java@v4',
                        '        with:',
                        '          java-version: \'21\'',
                        '          distribution: \'temurin\'',
                        '          cache: \'maven\'',
                        '',
                        '      - name: Run Smoke Test Group (JUnit 5 @Tag("smoke"))',
                        '        run: mvn -B test -Dgroups=smoke',
                        '',
                        '      - name: Upload Surefire Test Reports Artifact',
                        '        if: always()',
                        '        uses: actions/upload-artifact@v4',
                        '        with:',
                        '          name: surefire-reports',
                        '          path: target/surefire-reports/',
                        '          retention-days: 30'
                    ]),

                    createHeading2('5.2. Cơ chế hoạt động của Pipeline & Phân tách Smoke Test'),
                    createBullet('Các lớp unit test thuần không cần SQL Server cục bộ (SOF309_AssignmentGD1_ControllerTestSuite và ModularJavaScriptAndVisualFilterVerificationTest) được gắn annotation @Tag("smoke"), cho phép CI chạy cực nhanh (~13s) trên runner ubuntu-latest.', '1. Gắn thẻ @Tag("smoke"):'),
                    createBullet('Sử dụng biến ${selenium.exclude} trong pom.xml giúp các bài kiểm thử UI cần Tomcat + Chrome được tách riêng an toàn khỏi bước CI headless smoke test.', '2. Tách biệt Selenium UI:'),
                    createBullet('Cấu hình if: always() kết hợp actions/upload-artifact@v4 đảm bảo toàn bộ file XML/TXT trong target/surefire-reports/ luôn được tải lên mục Artifacts của GitHub Action Run dù build PASS hay FAIL, phục vụ truy vết lỗi.', '3. Lưu trữ Surefire Artifacts:'),

                    new Paragraph({ children: [new PageBreak()] }),

                    // ==========================================
                    // PHẦN 6: Y6 — NHẬT KÝ ỨNG DỤNG AI QUA 5 CÔNG ĐOẠN & DEBUG THỰC TẾ
                    // ==========================================
                    createHeading1('PHẦN 6: Y6 — MINH CHỨNG ỨNG DỤNG AI XUYÊN SUỐT 5 CÔNG ĐOẠN'),
                    createParagraph('Sinh viên ghi nhận đầy đủ quy trình phối hợp cùng AI qua toàn bộ 5 công đoạn bắt buộc của môn SOF309, bao gồm prompt, kết quả gốc, phân tích debug Stack Trace thực tế và bước hiệu chỉnh thủ công:'),

                    createStyledTable(
                        ['Công Đoạn (Y6)', 'Mục Tiêu Áp Dụng AI', 'Vấn Đề Phát Hiện / Stack Trace Thực Tế', 'Cách Xử Lý & Hiệu Chỉnh Đạt Chuẩn'],
                        [
                            ['1. Thiết kế Test Plan & Test Case (RAG)', 'Nạp Business Rules 18+, CCCD, BigDecimal, BWF để AI sinh ma trận EP, BVA, Decision Table', 'Bản thô ban đầu dùng kiểu double tính tiền và thiếu ranh giới 18+ / 8.0-14.5kg', 'Ép toàn bộ tính toán tiền tệ sang BigDecimal và phân tách 4 lớp @Nested JUnit 5'],
                            ['2. Viết Test Script & Selenium POM', 'Sinh Page Objects LoginPage, RegisterPage, AdminProductPage và bộ test Register/CRUD', 'Form đăng ký dùng dropdown liên hoàn 3 cấp VietnamAddress và input type=date', 'Dùng Select chờ options > 1 và JavascriptExecutor kích hoạt sự kiện input/change'],
                            ['3. Debug & Phân tích Stack Trace', 'Chẩn đoán lỗi khi thực thi test thực tế trên Tomcat & ChromeDriver', '1) ElementClickIntercepted tại (124, 1206) khi logout Admin; 2) Timeout chờ a[href*=action=add]; 3) T-SQL LIKE \'[AUTO_TEST]%\' không xóa được dòng test', '1) Tách selector .navbar-admin-vip & #globalConfirmModal.show; 2) Scope .admin-main-content tránh dropdown header; 3) Đổi sang CHARINDEX/prefix không chứa dấu ngoặc vuông'],
                            ['4. Viết Workflow CI/CD YAML', 'Tạo pipeline .github/workflows/maven-test.yml cho Maven + JUnit 5', 'Lệnh CI mặc định sẽ chạy test phụ thuộc SQL Server localhost nếu không lọc nhóm', 'Thêm @Tag("smoke") trên 2 suite độc lập và chạy mvn -B test -Dgroups=smoke'],
                            ['5. Code Review & Tối ưu', 'Rà soát chất lượng mã test và tính ổn định khi chạy lặp lại (Idempotency)', 'Client logout chờ 10s vô ích vì #globalConfirmModal luôn có sẵn trong DOM bởi animations.js', 'Chỉ kiểm tra modal confirm ở nhánh Admin logout; bổ sung @AfterEach/@AfterAll dọn sạch DB']
                        ],
                        [18, 22, 30, 30]
                    ),

                    createHeading2('6.1. Minh chứng Debug Stack Trace thực tế trong quá trình chạy Selenium'),
                    ...createCodeBlock([
                        '[Stack Trace 1 — Lỗi DOM Order & CSS Fixed Container khi Logout Admin]',
                        'org.openqa.selenium.ElementClickInterceptedException: element click intercepted: Element is not clickable at point (124, 1206)',
                        'Element: -> css selector: .admin-top-bar a[href$=\'/logout\'], .admin-sidebar a[href$=\'/logout\']',
                        '=> Phân tích: sidebar_admin_v1.jsp nằm trước admin_header_v1.jsp trong DOM và class thanh trên cùng là .navbar-admin-vip.',
                        '=> Khắc phục: Đổi selector chuyên biệt sang .navbar-admin-vip a[href$=\'/logout\'] nằm cố định ở top-right.',
                        '',
                        '[Stack Trace 2 — Lỗi ký tự đại diện bracket trong SQL Server T-SQL LIKE]',
                        'org.openqa.selenium.NoSuchElementException: Unable to locate element: form button[type=\'submit\'][title=\'Ngừng bán\']',
                        '=> Phân tích: DELETE FROM SAN_PHAM WHERE TenSanPham LIKE \'[AUTO_TEST]%\' bị SQL Server hiểu [AUTO_TEST] là character class',
                        '   nên bản ghi test cũ trạng thái Inactive vẫn còn tồn tại và che mất dòng mới tạo.',
                        '=> Khắc phục: Đổi tiền tố thành AUTO_TEST_SELENIUM và dùng CHARINDEX(\'[AUTO_TEST]\', TenSanPham) > 0 để dọn sạch DB.',
                        '',
                        '[Stack Trace 3 — Lỗi Parameterized Test LoginServlet nhánh Email vs Username]',
                        'expected: <Tên đăng nhập (Username) phải từ 3 đến 50 ký tự> but was: <Định dạng Email không hợp lệ.>',
                        '=> Phân tích: Chuỗi kiểm thử "user!@#$%" chứa ký tự \'@\' nên LoginServlet phân nhánh kiểm tra Email trước Username.',
                        '=> Khắc phục: Sửa dữ liệu biên sang "user!$%^&*" không chứa \'@\' để phủ đúng nhánh Username Validation.'
                    ]),

                    new Paragraph({ children: [new PageBreak()] }),

                    // ==========================================
                    // PHẦN 7: TỔNG KẾT HOÀN THIỆN Y1 – Y6
                    // ==========================================
                    createHeading1('PHẦN 7: TỔNG KẾT KẾT QUẢ KIỂM THỬ TỰ ĐỘNG TOÀN DIỆN (Y1 – Y6)'),
                    createParagraph('Sinh viên đã hoàn thành 100% và kiểm chứng thực thi thực tế toàn bộ 6 yêu cầu Y1 – Y6 của môn Kiểm thử nâng cao cùng AI (SOF309):'),
                    createBullet('Hoàn thiện hệ thống website SMASH Badminton Shop chạy ổn định trên Tomcat 10.1.43 + SQL Server, kiến trúc phân tầng rõ ràng.', 'Đạt yêu cầu Y1:'),
                    createBullet('Xây dựng Test Plan và thiết kế ma trận test cases đầy đủ theo 4 kỹ thuật EP, BVA, Decision Table, State Transition kết hợp RAG.', 'Đạt yêu cầu Y2:'),
                    createBullet('Cấu hình JUnit 5 + Maven Surefire chạy đạt 485/485 unit/integration tests và 24/24 smoke tests (100% PASS).', 'Đạt yêu cầu Y3:'),
                    createBullet('Xây dựng bộ Selenium WebDriver 4 + Page Object Model kiểm thử tự động thực tế cho Đăng nhập (20 cases), Đăng ký (7 cases) và CRUD Sản phẩm (5 cases) đạt 32/32 PASS.', 'Đạt yêu cầu Y4:'),
                    createBullet('Triển khai GitHub Actions CI/CD (.github/workflows/maven-test.yml) kích hoạt theo push/PR, chạy nhóm smoke và upload Surefire Artifacts.', 'Đạt yêu cầu Y5:'),
                    createBullet('Lưu vết đầy đủ 5 công đoạn ứng dụng AI kèm Stack Trace debug thực tế từ ChromeDriver và JUnit 5.', 'Đạt yêu cầu Y6:'),

                    new Paragraph({
                        children: [
                            new TextRun({
                                text: '--- HẾT BÁO CÁO ASSIGNMENT SOF309 (Y1 – Y6) ---',
                                bold: true,
                                size: 22,
                                color: '64748B',
                                font: 'Segoe UI'
                            })
                        ],
                        alignment: AlignmentType.CENTER,
                        spacing: { before: 400, after: 200 }
                    })
                ]
            }
        ]
    });

    const outputPath = path.resolve(__dirname, '..', 'SOF309_AssignmentGD1_TD01725.docx');
    const buffer = await Packer.toBuffer(doc);
    fs.writeFileSync(outputPath, buffer);
    console.log(`✅ Xuất thành công file báo cáo: ${outputPath} (${buffer.length} bytes)`);
}

generateDocx().catch(err => {
    console.error('❌ Lỗi sinh tài liệu:', err);
    process.exit(1);
});
