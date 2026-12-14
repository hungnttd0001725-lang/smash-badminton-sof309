<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ taglib prefix="c" uri="jakarta.tags.core" %>
        <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
            <%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
                <fmt:setLocale value="vi_VN" />
                <!DOCTYPE html>
                <html lang="vi">

                <head>
                    <meta charset="UTF-8" />
                    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
                    <title>Cổng Tra Cứu Hóa Đơn Điện Tử &amp; MST - BADMINTON SHOP PRO</title>
                    <link rel="icon" type="image/svg+xml"
                        href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Ctext y='.9em' font-size='90'%3E%F0%9F%A7%BE%3C/text%3E%3C/svg%3E" />
                    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
                        rel="stylesheet" />
                    <link rel="stylesheet"
                        href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" />
                    <link rel="preconnect" href="https://fonts.googleapis.com" />
                    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
                    <link
                        href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&display=swap"
                        rel="stylesheet" />
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css" />
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/components.css" />
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/luxury-vip-2026.css" />
                    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/effects.css" />
                    <style>
                        :root {
                            --bs-body-font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                            --corporate-bg: #eef2f7;
                            --corporate-surface: #ffffff;
                            --corporate-border: #e2e8f0;
                            --corporate-border-hover: #93c5fd;
                            --primary-gradient: linear-gradient(135deg, #020617 0%, #0f172a 30%, #064e3b 65%, #065f46 100%);
                            --accent-gradient: linear-gradient(135deg, #059669 0%, #10b981 40%, #d97706 100%);
                            --card-shadow: 0 20px 50px -12px rgba(15, 23, 42, 0.10);
                            --transition-smooth: all 0.38s cubic-bezier(0.16, 1, 0.3, 1);
                            --glow-blue: 0 0 28px rgba(37, 99, 235, 0.18), 0 0 56px rgba(37, 99, 235, 0.08);
                            --glow-green: 0 0 28px rgba(5, 150, 105, 0.18), 0 0 56px rgba(5, 150, 105, 0.08);
                            --glow-amber: 0 0 28px rgba(217, 119, 6, 0.18), 0 0 56px rgba(217, 119, 6, 0.08);
                        }

                        body {
                            background-color: var(--corporate-bg);
                            background-image:
                                radial-gradient(ellipse at 0% 0%, rgba(5, 150, 105, 0.08) 0px, transparent 55%),
                                radial-gradient(ellipse at 100% 0%, rgba(37, 99, 235, 0.07) 0px, transparent 55%),
                                radial-gradient(ellipse at 50% 100%, rgba(245, 158, 11, 0.06) 0px, transparent 55%),
                                radial-gradient(ellipse at 75% 50%, rgba(139, 92, 246, 0.04) 0px, transparent 50%);
                            color: #1e293b;
                            min-height: 100vh;
                            display: flex;
                            flex-direction: column;
                        }

                        .font-tech {
                            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                        }

                        /* ═══ HERO BANNER — ULTRA VIP AURORA ═══ */
                        .portal-hero {
                            background: var(--primary-gradient);
                            border-radius: 42px;
                            padding: 74px 30px 70px;
                            color: #ffffff;
                            margin-bottom: 48px;
                            position: relative;
                            overflow: hidden;
                            box-shadow: 0 32px 80px -20px rgba(6, 78, 59, 0.5), 0 0 0 1px rgba(255, 255, 255, 0.08);
                            border: 1px solid rgba(255, 255, 255, 0.12);
                        }

                        .portal-hero::before {
                            content: '';
                            position: absolute;
                            top: -200px;
                            right: -200px;
                            width: 560px;
                            height: 560px;
                            background: radial-gradient(circle, rgba(16, 185, 129, 0.38) 0%, rgba(5, 150, 105, 0.18) 45%, transparent 70%);
                            border-radius: 50%;
                            z-index: 1;
                            filter: blur(64px);
                            animation: aurora-pulse 6s ease-in-out infinite alternate;
                        }

                        .portal-hero::after {
                            content: '';
                            position: absolute;
                            bottom: -180px;
                            left: -160px;
                            width: 480px;
                            height: 480px;
                            background: radial-gradient(circle, rgba(37, 99, 235, 0.22) 0%, rgba(6, 78, 59, 0.14) 45%, transparent 70%);
                            border-radius: 50%;
                            z-index: 1;
                            filter: blur(72px);
                            animation: aurora-pulse 8s ease-in-out infinite alternate-reverse;
                        }

                        @keyframes aurora-pulse {
                            0% {
                                transform: scale(1);
                                opacity: 0.8;
                            }

                            100% {
                                transform: scale(1.2) translate(20px, -10px);
                                opacity: 1;
                            }
                        }

                        .portal-tabs {
                            display: inline-flex;
                            background: rgba(255, 255, 255, 0.13);
                            padding: 6px;
                            border-radius: 44px;
                            backdrop-filter: blur(16px);
                            -webkit-backdrop-filter: blur(16px);
                            border: 1px solid rgba(255, 255, 255, 0.22);
                            margin-bottom: 28px;
                            position: relative;
                            z-index: 2;
                            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15), inset 0 1px 0 rgba(255, 255, 255, 0.1);
                        }

                        .portal-tab-btn {
                            padding: 10px 24px;
                            border-radius: 30px;
                            border: none;
                            background: transparent;
                            color: rgba(255, 255, 255, 0.85);
                            font-weight: 600;
                            font-size: 0.95rem;
                            transition: var(--transition-smooth);
                            text-decoration: none;
                            display: inline-flex;
                            align-items: center;
                            gap: 8px;
                        }

                        .portal-tab-btn:hover {
                            color: #ffffff;
                            background: rgba(255, 255, 255, 0.1);
                        }

                        .portal-tab-btn.active {
                            background: linear-gradient(135deg, #ffffff 0%, #f0fdf4 100%);
                            color: #064e3b;
                            box-shadow: 0 6px 22px rgba(0, 0, 0, 0.22), 0 2px 6px rgba(0, 0, 0, 0.1);
                            font-weight: 700;
                        }

                        .portal-search-box {
                            max-width: 750px;
                            margin: 0 auto;
                            position: relative;
                            z-index: 2;
                        }

                        .search-input-portal {
                            height: 74px;
                            border-radius: 37px;
                            padding-left: 36px;
                            padding-right: 200px;
                            font-size: 1.05rem;
                            font-weight: 500;
                            border: 2px solid rgba(255, 255, 255, 0.25);
                            background: rgba(255, 255, 255, 0.98);
                            backdrop-filter: blur(20px);
                            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
                            transition: var(--transition-smooth);
                            color: #0f172a;
                        }

                        .search-input-portal::placeholder {
                            color: #64748b;
                            font-weight: 400;
                        }

                        .search-input-portal:focus {
                            background: #ffffff;
                            border-color: #10b981;
                            box-shadow: 0 0 0 6px rgba(5, 150, 105, 0.18), 0 20px 40px rgba(0, 0, 0, 0.12);
                            outline: none;
                        }

                        .search-btn-portal {
                            position: absolute;
                            right: 7px;
                            top: 7px;
                            height: 60px;
                            border-radius: 30px;
                            padding: 0 34px;
                            font-weight: 700;
                            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                            background: var(--accent-gradient);
                            border: none;
                            color: #ffffff;
                            transition: var(--transition-smooth);
                            box-shadow: 0 10px 25px rgba(5, 150, 105, 0.4);
                            letter-spacing: 0.5px;
                            position: absolute;
                            overflow: hidden;
                            z-index: 1;
                        }

                        .search-btn-portal::before {
                            content: '';
                            position: absolute;
                            top: 0;
                            left: -100%;
                            width: 100%;
                            height: 100%;
                            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.35), transparent);
                            transition: 0.6s ease;
                        }

                        .search-btn-portal:hover::before {
                            left: 100%;
                        }

                        .search-btn-portal:hover {
                            transform: translateY(-2px) scale(1.02);
                            box-shadow: 0 16px 36px rgba(5, 150, 105, 0.55);
                            color: #ffffff;
                        }

                        .search-btn-portal:active {
                            transform: translateY(0) scale(0.98);
                        }

                        /* ═══ INVOICE SHEET — GLASS PREMIUM ═══ */
                        .invoice-sheet {
                            background: linear-gradient(180deg, #ffffff 0%, #fafcff 100%);
                            border: 1.5px solid rgba(226, 232, 240, 0.85);
                            border-radius: 40px;
                            padding: 56px;
                            box-shadow: var(--card-shadow), 0 0 0 1px rgba(255, 255, 255, 0.6) inset;
                            margin-bottom: 48px;
                            position: relative;
                            overflow: hidden;
                            animation: slideUpFade 0.55s cubic-bezier(0.16, 1, 0.3, 1) forwards;
                        }

                        @keyframes slideUpFade {
                            from {
                                opacity: 0;
                                transform: translateY(32px) scale(0.984);
                            }

                            to {
                                opacity: 1;
                                transform: translateY(0) scale(1);
                            }
                        }

                        .invoice-sheet::before {
                            content: '';
                            position: absolute;
                            top: 0;
                            left: 0;
                            right: 0;
                            height: 5px;
                            background: linear-gradient(90deg, #059669 0%, #10b981 35%, #f59e0b 65%, #ef4444 100%);
                            border-radius: 40px 40px 0 0;
                        }

                        .text-nowrap-item {
                            white-space: nowrap;
                            overflow: hidden;
                            text-overflow: ellipsis;
                        }

                        .meta-pill {
                            background: #f8fafc;
                            border: 1px solid #e2e8f0;
                            padding: 26px 30px;
                            border-radius: 24px;
                            box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.01);
                        }

                        .info-grid-row {
                            display: flex;
                            justify-content: space-between;
                            align-items: center;
                            padding: 11px 0;
                            border-bottom: 1px dashed #e2e8f0;
                            font-size: 0.94rem;
                        }

                        .info-grid-row:last-child {
                            border-bottom: none;
                        }

                        .info-card-box {
                            background: linear-gradient(160deg, #f8fafc 0%, #ffffff 100%);
                            border: 1.5px solid #e2e8f0;
                            border-radius: 28px;
                            padding: 30px;
                            height: 100%;
                            transition: var(--transition-smooth);
                            position: relative;
                            overflow: hidden;
                        }

                        .info-card-box::before {
                            content: '';
                            position: absolute;
                            top: 0;
                            left: 0;
                            right: 0;
                            height: 3px;
                            border-radius: 28px 28px 0 0;
                            background: var(--accent-gradient);
                            opacity: 0;
                            transition: opacity 0.3s ease;
                        }

                        .info-card-box:hover::before {
                            opacity: 1;
                        }

                        .info-card-box:hover {
                            border-color: #93c5fd;
                            box-shadow: var(--glow-blue), 0 15px 40px -10px rgba(15, 23, 42, 0.08);
                            transform: translateY(-3px);
                            background: #ffffff;
                        }

                        /* ═══ 3 CLUSTERS: Emerald / Sapphire / Amber ═══ */
                        .seller-cluster-box {
                            background: linear-gradient(150deg, #f0fdf4 0%, #dcfce7 50%, #ffffff 100%);
                            border: 1.5px solid #a7f3d0;
                            border-left: 5px solid #10b981;
                            border-radius: 26px;
                            padding: 26px;
                            transition: var(--transition-smooth);
                            position: relative;
                            overflow: hidden;
                        }

                        .seller-cluster-box:hover {
                            border-color: #10b981;
                            box-shadow: var(--glow-green), 0 14px 36px rgba(16, 185, 129, 0.16);
                            transform: translateY(-2px);
                        }

                        .customer-cluster-box {
                            background: linear-gradient(150deg, #eff6ff 0%, #dbeafe 50%, #ffffff 100%);
                            border: 1.5px solid #93c5fd;
                            border-left: 5px solid #2563eb;
                            border-radius: 26px;
                            padding: 26px;
                            transition: var(--transition-smooth);
                            position: relative;
                            overflow: hidden;
                        }

                        .customer-cluster-box:hover {
                            border-color: #2563eb;
                            box-shadow: var(--glow-blue), 0 14px 36px rgba(37, 99, 235, 0.16);
                            transform: translateY(-2px);
                        }

                        .payment-cluster-box {
                            background: linear-gradient(150deg, #fffbeb 0%, #fef3c7 50%, #ffffff 100%);
                            border: 1.5px solid #fcd34d;
                            border-left: 5px solid #d97706;
                            border-radius: 26px;
                            padding: 26px;
                            transition: var(--transition-smooth);
                            position: relative;
                            overflow: hidden;
                        }

                        .payment-cluster-box:hover {
                            border-color: #d97706;
                            box-shadow: var(--glow-amber), 0 14px 36px rgba(217, 119, 6, 0.16);
                            transform: translateY(-2px);
                        }

                        /* ═══ TABLE — PREMIUM WRAPPER ═══ */
                        .table-custom-wrapper {
                            border-radius: 28px;
                            border: 1.5px solid #e2e8f0;
                            overflow: hidden;
                            overflow-x: auto;
                            -webkit-overflow-scrolling: touch;
                            background: #ffffff;
                            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.04), 0 0 0 1px rgba(255, 255, 255, 0.8) inset;
                        }

                        .table-custom-wrapper::-webkit-scrollbar {
                            height: 8px;
                        }

                        .table-custom-wrapper::-webkit-scrollbar-track {
                            background: #f1f5f9;
                            border-radius: 8px;
                        }

                        .table-custom-wrapper::-webkit-scrollbar-thumb {
                            background: linear-gradient(90deg, #cbd5e1, #94a3b8);
                            border-radius: 8px;
                        }

                        .table-custom-wrapper::-webkit-scrollbar-thumb:hover {
                            background: linear-gradient(90deg, #94a3b8, #64748b);
                        }

                        .table-custom {
                            border-collapse: collapse;
                            width: 100%;
                            margin-bottom: 0;
                        }

                        .table-custom thead th {
                            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
                            color: #e2e8f0;
                            border: 1px solid rgba(255, 255, 255, 0.06);
                            padding: 17px 18px;
                            font-family: 'Inter', sans-serif;
                            font-weight: 700;
                            font-size: 0.83rem;
                            letter-spacing: 0.9px;
                            text-align: center;
                            text-transform: uppercase;
                            white-space: nowrap;
                        }

                        .table-custom thead th:nth-child(2) {
                            text-align: left;
                        }

                        .table-custom tbody td {
                            padding: 15px 18px;
                            vertical-align: middle;
                            border: 1px solid #f1f5f9;
                            color: #334155;
                            font-size: 0.93rem;
                            background-color: #ffffff;
                            transition: all 0.2s ease;
                        }

                        .table-custom tbody tr:nth-child(even) td {
                            background-color: #fafcff;
                        }

                        .table-custom tbody tr:hover td {
                            background-color: #eff6ff;
                        }

                        .table-custom tbody tr:hover {
                            box-shadow: inset 3px 0 0 #2563eb;
                        }

                        .table-custom tbody td.text-thanh-tien {
                            font-weight: 900;
                            color: #dc2626;
                            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
                            font-size: 1.08rem;
                            letter-spacing: -0.3px;
                        }

                        .total-summary-box {
                            background: linear-gradient(135deg, #f8fafc 0%, #f1f5f9 100%);
                            border: 1.5px solid #e2e8f0;
                            border-radius: 30px;
                            padding: 36px;
                            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.03);
                        }

                        /* ═══ MST PROFILE HERO — ULTRA DEEP DARK ═══ */
                        .mst-profile-hero {
                            background: #ffffff;
                            border: 1.5px solid #e2e8f0;
                            border-radius: 24px;
                            padding: 30px;
                            color: #0f172a;
                            position: relative;
                            overflow: hidden;
                            margin-bottom: 24px;
                            box-shadow: 0 8px 30px -4px rgba(0, 0, 0, 0.05);
                        }

                        .mst-profile-hero::before {
                            content: '';
                            position: absolute;
                            top: -130px;
                            right: -130px;
                            width: 380px;
                            height: 380px;
                            background: radial-gradient(circle, rgba(16, 185, 129, 0.34) 0%, rgba(5, 150, 105, 0.14) 50%, transparent 70%);
                            border-radius: 50%;
                            pointer-events: none;
                            animation: aurora-pulse 7s ease-in-out infinite alternate;
                        }

                        .mst-profile-hero::after {
                            content: '';
                            position: absolute;
                            bottom: -80px;
                            left: -60px;
                            width: 260px;
                            height: 260px;
                            background: radial-gradient(circle, rgba(245, 158, 11, 0.18) 0%, transparent 70%);
                            border-radius: 50%;
                            pointer-events: none;
                            animation: aurora-pulse 9s ease-in-out infinite alternate-reverse;
                        }

                        .mst-highlight-pill {
                            background: linear-gradient(135deg, #ffffff 0%, #f0fdf4 100%);
                            color: #047857;
                            font-size: 1.4rem;
                            font-weight: 900;
                            letter-spacing: 2.5px;
                            padding: 8px 24px;
                            border-radius: 18px;
                            border: 2px solid #10b981;
                            box-shadow: 0 8px 26px rgba(16, 185, 129, 0.32), 0 0 0 4px rgba(16, 185, 129, 0.08);
                            display: inline-flex;
                            align-items: center;
                            gap: 12px;
                            transition: var(--transition-smooth);
                        }

                        .mst-highlight-pill:hover {
                            transform: scale(1.03);
                            box-shadow: 0 12px 32px rgba(16, 185, 129, 0.42), 0 0 0 6px rgba(16, 185, 129, 0.12);
                        }

                        /* ═══ 3 MST CLUSTER CARDS — VIP GRADIENT ═══ */
                        .mst-cluster-card {
                            background: #ffffff;
                            border: 1.5px solid #e2e8f0;
                            border-radius: 22px;
                            padding: 24px;
                            height: 100%;
                            transition: var(--transition-smooth);
                            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.04);
                        }

                        .mst-cluster-blue {
                            border-top: 4px solid #2563eb;
                        }

                        .mst-cluster-green {
                            border-top: 4px solid #059669;
                        }

                        .mst-cluster-amber {
                            border-top: 4px solid #d97706;
                        }

                        .mst-cluster-title {
                            font-size: 0.88rem;
                            font-weight: 800;
                            letter-spacing: 0.8px;
                            text-transform: uppercase;
                            margin-bottom: 14px;
                            display: flex;
                            align-items: center;
                            gap: 8px;
                            padding-bottom: 10px;
                            border-bottom: 1px dashed rgba(0, 0, 0, 0.1);
                        }

                        /* ═══ 4 KPI METRIC CARDS — NEON ACCENT ═══ */
                        .kpi-card-vibrant {
                            border-radius: 22px;
                            padding: 22px;
                            background: #ffffff;
                            border: 1.5px solid #e2e8f0;
                            transition: var(--transition-smooth);
                            position: relative;
                            overflow: hidden;
                            display: flex;
                            flex-direction: column;
                            justify-content: space-between;
                            height: 100%;
                            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.03);
                        }

                        .kpi-card-vibrant:hover {
                            transform: translateY(-4px);
                            box-shadow: 0 14px 30px rgba(0, 0, 0, 0.08);
                        }

                        .kpi-blue {
                            border-top: 4px solid #2563eb;
                        }

                        .kpi-red {
                            border-top: 4px solid #ef4444;
                        }

                        .kpi-purple {
                            border-top: 4px solid #8b5cf6;
                        }

                        .kpi-amber {
                            border-top: 4px solid #f59e0b;
                        }

                        .kpi-icon-wrap {
                            width: 52px;
                            height: 52px;
                            border-radius: 16px;
                            display: flex;
                            align-items: center;
                            justify-content: center;
                            font-size: 1.5rem;
                            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.07);
                            transition: var(--transition-smooth);
                        }

                        .kpi-card-vibrant:hover .kpi-icon-wrap {
                            transform: scale(1.12) rotate(6deg);
                            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.12);
                        }

                        .table-header-banner {
                            padding: 18px 26px;
                            color: #ffffff;
                            display: flex;
                            align-items: center;
                            justify-content: space-between;
                            flex-wrap: wrap;
                            gap: 12px;
                            position: relative;
                            overflow: hidden;
                        }

                        .table-header-banner::before {
                            content: '';
                            position: absolute;
                            top: -40px;
                            right: -40px;
                            width: 150px;
                            height: 150px;
                            background: rgba(255, 255, 255, 0.07);
                            border-radius: 50%;
                            pointer-events: none;
                        }

                        .table-header-blue {
                            background: linear-gradient(135deg, #1e3a8a 0%, #1d4ed8 50%, #2563eb 100%);
                            box-shadow: 0 4px 20px rgba(29, 78, 216, 0.3);
                        }

                        .table-header-emerald {
                            background: linear-gradient(135deg, #064e3b 0%, #047857 50%, #059669 100%);
                            box-shadow: 0 4px 20px rgba(5, 150, 105, 0.3);
                        }

                        @media (max-width: 768px) {
                            .search-input-portal {
                                height: 60px;
                                font-size: 0.95rem;
                                padding-left: 20px;
                                padding-right: 150px;
                            }

                            .search-btn-portal {
                                height: 48px;
                                right: 6px;
                                top: 6px;
                                padding: 0 20px;
                                font-size: 0.88rem;
                            }
                        }

                        @media (max-width: 576px) {
                            .search-input-portal {
                                height: 52px;
                                padding-left: 16px;
                                padding-right: 16px;
                                border-radius: 16px;
                            }

                            .search-btn-portal {
                                position: static;
                                width: 100%;
                                margin-top: 10px;
                                height: 48px;
                                border-radius: 16px;
                            }

                            .search-box-portal {
                                display: flex;
                                flex-direction: column;
                            }
                        }

                        /* Buyer Blue Confirmation Stamp */
                        .official-blue-stamp {
                            display: inline-block;
                            border: 3.5px double #2563eb;
                            border-radius: 22px;
                            padding: 14px 24px;
                            background: linear-gradient(145deg, rgba(239, 246, 255, 0.98) 0%, rgba(219, 234, 254, 0.92) 100%);
                            color: #2563eb;
                            text-align: center;
                            transform: rotate(2deg);
                            box-shadow: 0 12px 30px -5px rgba(37, 99, 235, 0.25), inset 0 0 14px rgba(37, 99, 235, 0.05);
                            margin: 4px auto;
                            position: relative;
                            max-width: 350px;
                            user-select: none;
                            -webkit-print-color-adjust: exact !important;
                            print-color-adjust: exact !important;
                            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
                        }

                        .official-blue-stamp:hover {
                            transform: rotate(0deg) translateY(-4px) scale(1.03);
                            box-shadow: 0 20px 42px -5px rgba(37, 99, 235, 0.38), inset 0 0 18px rgba(37, 99, 235, 0.08);
                        }

                        .official-blue-stamp .stamp-inner-border {
                            border: 1.5px dashed #3b82f6;
                            border-radius: 14px;
                            padding: 10px 16px;
                            background: rgba(255, 255, 255, 0.45);
                        }

                        .blue-stamp-header {
                            font-size: 0.74rem;
                            font-weight: 800;
                            letter-spacing: 0.8px;
                            text-transform: uppercase;
                            color: #1d4ed8;
                        }

                        .blue-stamp-status {
                            font-family: 'Inter', sans-serif;
                            font-size: 1.2rem;
                            font-weight: 900;
                            letter-spacing: 1.2px;
                            color: #2563eb;
                            margin: 4px 0 2px 0;
                            text-shadow: 0 0 1px rgba(37, 99, 235, 0.3);
                        }

                        .blue-stamp-stars {
                            font-size: 0.85rem;
                            color: #3b82f6;
                            letter-spacing: 5px;
                            line-height: 1;
                        }

                        .blue-stamp-sub {
                            font-size: 0.72rem;
                            font-weight: 800;
                            text-transform: uppercase;
                            letter-spacing: 1.2px;
                            color: #1e40af;
                            margin-top: 3px;
                        }

                        .blue-stamp-meta {
                            font-size: 0.7rem;
                            font-weight: 600;
                            color: #1e3a8a;
                            line-height: 1.35;
                        }

                        .blue-stamp-cert {
                            font-size: 0.65rem;
                            font-weight: 700;
                            color: #1d4ed8;
                            background: #dbeafe;
                            border-radius: 6px;
                            padding: 3px 10px;
                            display: inline-block;
                            margin-top: 6px;
                        }

                        /* Official Corporate Red Digital Seal Stamp (Dấu Mộc Đỏ Doanh Nghiệp) */
                        .official-red-stamp {
                            display: inline-block;
                            border: 3px double #dc2626;
                            border-radius: 20px;
                            padding: 12px 20px;
                            background: linear-gradient(145deg, rgba(254, 242, 242, 0.98) 0%, rgba(254, 226, 226, 0.92) 100%);
                            color: #dc2626;
                            text-align: center;
                            transform: rotate(-3deg);
                            box-shadow: 0 12px 30px -5px rgba(220, 38, 38, 0.22), inset 0 0 14px rgba(220, 38, 38, 0.05);
                            margin: 8px auto;
                            position: relative;
                            max-width: 340px;
                            user-select: none;
                            -webkit-print-color-adjust: exact !important;
                            print-color-adjust: exact !important;
                            transition: all 0.35s cubic-bezier(0.16, 1, 0.3, 1);
                        }

                        .official-red-stamp:hover {
                            transform: rotate(0deg) translateY(-4px) scale(1.03);
                            box-shadow: 0 20px 42px -5px rgba(220, 38, 38, 0.35), inset 0 0 18px rgba(220, 38, 38, 0.08);
                        }

                        .official-red-stamp .stamp-inner-border {
                            border: 1.5px dashed #dc2626;
                            border-radius: 12px;
                            padding: 8px 12px;
                            background: rgba(255, 255, 255, 0.45);
                        }

                        .stamp-company-header {
                            font-size: 0.72rem;
                            font-weight: 800;
                            letter-spacing: 0.5px;
                            text-transform: uppercase;
                            color: #b91c1c;
                        }

                        .stamp-main-status {
                            font-size: 1.15rem;
                            font-weight: 900;
                            letter-spacing: 1px;
                            color: #dc2626;
                            margin: 3px 0 1px 0;
                            text-shadow: 0 0 1px rgba(220, 38, 38, 0.2);
                        }

                        .stamp-stars {
                            font-size: 0.75rem;
                            color: #dc2626;
                            letter-spacing: 4px;
                            line-height: 1;
                        }

                        .stamp-sub-text {
                            font-size: 0.68rem;
                            font-weight: 700;
                            text-transform: uppercase;
                            letter-spacing: 1px;
                            color: #991b1b;
                            margin-top: 2px;
                        }

                        .stamp-meta,
                        .stamp-date {
                            font-size: 0.65rem;
                            font-weight: 600;
                            color: #7f1d1d;
                            line-height: 1.3;
                        }

                        .stamp-cert {
                            font-size: 0.62rem;
                            font-weight: 700;
                            color: #b91c1c;
                            background: #fee2e2;
                            border-radius: 4px;
                            padding: 2px 8px;
                            display: inline-block;
                            margin-top: 4px;
                        }

                        /* ═══ TABLE BUTTONS & PILLS VIP PRO ═══ */
                        .table-custom .btn-outline-primary {
                            border-color: #bfdbfe;
                            color: #2563eb;
                            background: #eff6ff;
                            transition: var(--transition-smooth);
                        }

                        .table-custom .btn-outline-primary:hover {
                            background: #2563eb;
                            border-color: #2563eb;
                            color: #ffffff;
                            transform: translateY(-2px);
                            box-shadow: 0 4px 14px rgba(37, 99, 235, 0.35);
                        }

                        .table-custom .btn-primary {
                            background: linear-gradient(135deg, #059669 0%, #10b981 100%);
                            border: none;
                            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
                            transition: var(--transition-smooth);
                        }

                        .table-custom .btn-primary:hover {
                            background: linear-gradient(135deg, #047857 0%, #059669 100%);
                            transform: translateY(-2px);
                            box-shadow: 0 6px 18px rgba(16, 185, 129, 0.45);
                            color: #ffffff;
                        }

                        .table-custom .btn-outline-secondary {
                            border-color: #e2e8f0;
                            color: #64748b;
                            background: #f8fafc;
                            transition: var(--transition-smooth);
                        }

                        .table-custom .btn-outline-secondary:hover {
                            background: #0f172a;
                            border-color: #0f172a;
                            color: #ffffff;
                            transform: translateY(-2px);
                            box-shadow: 0 4px 12px rgba(15, 23, 42, 0.25);
                        }

                        /* ═══ ALERTS GLASSMORPHISM ═══ */
                        .alert.rounded-4 {
                            border-radius: 24px !important;
                            backdrop-filter: blur(12px);
                            -webkit-backdrop-filter: blur(12px);
                            border: 1px solid rgba(0, 0, 0, 0.06) !important;
                            box-shadow: 0 12px 32px rgba(0, 0, 0, 0.04);
                            transition: var(--transition-smooth);
                        }

                        .alert.bg-danger {
                            border-left: 6px solid #ef4444 !important;
                        }

                        .alert.bg-warning {
                            border-left: 6px solid #f59e0b !important;
                        }

                        @media print {
                            body * {
                                visibility: hidden;
                            }

                            .invoice-sheet,
                            .invoice-sheet * {
                                visibility: visible;
                            }

                            .invoice-sheet {
                                position: absolute;
                                left: 0;
                                top: 0;
                                width: 100%;
                                border: none !important;
                                box-shadow: none !important;
                                padding: 0 !important;
                            }

                            .invoice-sheet::before {
                                display: none !important;
                            }

                            .no-print {
                                display: none !important;
                            }
                        }
                    </style>
                </head>

                <body>
                    <jsp:include page="/views/layout/header_v1.jsp" />

                    <div class="container-fluid container-fluid-px py-4">
                        <!-- Breadcrumb -->
                        <nav aria-label="breadcrumb" class="mb-3 no-print">
                            <ol class="breadcrumb bg-transparent p-0 mb-0 small">
                                <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/home"
                                        class="text-decoration-none text-muted fw-medium">Trang chủ</a></li>
                                <li class="breadcrumb-item active text-primary fw-bold" aria-current="page">Tra cứu hóa
                                    đơn & Mã Số Thuế</li>
                            </ol>
                        </nav>

                        <!-- Search Banner / Hero -->
                        <div class="portal-hero text-center no-print">
                            <div class="position-relative z-2">
                                <span
                                    class="badge bg-white bg-opacity-10 text-warning border border-warning border-opacity-30 px-4 py-2.5 rounded-pill fw-bold mb-3 shadow-sm"
                                    style="font-size: 0.88rem;">
                                    <i class="bi bi-shield-fill-check me-1.5 text-warning"></i> Cổng Tra Cứu Hóa Đơn &
                                    Thuế Điện Tử Cao Cấp
                                </span>
                                <h1 class="font-tech fw-bold mb-3 text-white"
                                    style="font-size: 2.8rem; letter-spacing: -1px;">
                                    BADMINTON SHOP Tax &amp; E-Invoicing
                                </h1>
                                <p class="text-light opacity-75 mb-4 mx-auto"
                                    style="max-width: 640px; font-size: 1.05rem; line-height: 1.6;">
                                    Xác thực chứng từ giao dịch thương mại minh bạch, tra cứu hóa đơn VAT điện tử & lịch
                                    sử thuế theo Mã Số Thuế chính xác tuyệt đối.
                                </p>

                                <!-- Navigation Tabs -->
                                <div class="portal-tabs">
                                    <a href="${pageContext.request.contextPath}/invoice/lookup"
                                        class="portal-tab-btn ${activeTab != 'mst' ? 'active' : ''}">
                                        <i class="bi bi-receipt"></i> Tra Cứu Mã Hóa Đơn
                                    </a>
                                    <a href="${pageContext.request.contextPath}/invoice/lookup?type=mst" <a
                                        href="${pageContext.request.contextPath}/invoice/lookup?type=mst${not empty sessionScope.user.maSoThue ? ('&mst=' += sessionScope.user.maSoThue) : (not empty sessionScope.user.cccd ? ('&mst=' += sessionScope.user.cccd) : '')}"
                                        class="portal-tab-btn ${activeTab == 'mst' ? 'active' : ''}">
                                        <i class="bi bi-building"></i> Tra Cứu Theo Mã Số Thuế (MST)
                                    </a>
                                </div>

                                <!-- Form 1: Search by Invoice Code -->
                                <c:if test="${activeTab != 'mst'}">
                                    <div class="portal-search-box">
                                        <form action="${pageContext.request.contextPath}/invoice/lookup" method="GET"
                                            class="position-relative">
                                            <input type="text" name="code" class="form-control search-input-portal"
                                                placeholder="Nhập mã tra cứu hóa đơn (Ví dụ: INV-A1B2C3D4)..."
                                                value="${fn:escapeXml(searchedCode)}" required autocomplete="off" />
                                            <button type="submit" class="search-btn-portal">
                                                <i class="bi bi-search me-1.5"></i> Tra Cứu
                                            </button>
                                        </form>
                                    </div>
                                </c:if>

                                <!-- Form 2: Search by MST -->
                                <c:if test="${activeTab == 'mst'}">
                                    <div class="portal-search-box">
                                        <form action="${pageContext.request.contextPath}/invoice/lookup" method="GET"
                                            class="position-relative">
                                            <input type="hidden" name="type" value="mst" />
                                            <c:set var="boundMst"
                                                value="${not empty customerMst ? customerMst : (not empty sessionScope.user.maSoThue ? sessionScope.user.maSoThue : sessionScope.user.cccd)}" />
                                            <input type="text" name="mst" class="form-control search-input-portal"
                                                placeholder="Nhập Mã Số Thuế của bạn (Ví dụ: 0312345678)..."
                                                value="${fn:escapeXml(not empty customerMst ? customerMst : sessionScope.user.maSoThue)}"
                                                value="${fn:escapeXml(boundMst)}" required autocomplete="off" />
                                            <button type="submit" class="search-btn-portal">
                                                <i class="bi bi-search me-1.5"></i> Tra Cứu MST
                                            </button>
                                        </form>
                                        <small class="text-white-50 mt-2 d-block">
                                            * Lưu ý: Khách hàng cần đăng nhập và đã cung cấp MST trên hồ sơ cá nhân để
                                            bảo vệ dữ liệu thuế.
                                        </small>
                                    </div>
                                </c:if>
                            </div>
                        </div>

                        <!-- Alert Error Message (Code Lookup) -->
                        <c:if test="${not empty errorMessage}">
                            <div
                                class="alert rounded-4 p-4 mb-4 shadow-sm border-0 bg-danger bg-opacity-10 text-danger d-flex align-items-center gap-3 no-print">
                                <i class="bi bi-exclamation-triangle-fill fs-2 flex-shrink-0 text-danger"></i>
                                <div class="small">
                                    <strong class="font-tech d-block mb-1 fs-6">Không tìm thấy dữ liệu hóa đơn</strong>
                                    <span class="opacity-75">${fn:escapeXml(errorMessage)}</span>
                                </div>
                            </div>
                        </c:if>

                        <!-- Alert Error Message (MST Lookup) -->
                        <c:if test="${not empty errorMessageMst}">
                            <div
                                class="alert rounded-4 p-4 mb-4 shadow-sm border-0 bg-warning bg-opacity-10 text-dark d-flex align-items-center justify-content-between flex-wrap gap-3 no-print">
                                <div class="d-flex align-items-center gap-3">
                                    <i class="bi bi-shield-exclamation fs-2 flex-shrink-0 text-warning"></i>
                                    <div class="small">
                                        <strong class="font-tech d-block mb-1 fs-6 text-dark">Thông báo tra cứu Mã Số
                                            Thuế</strong>
                                        <span class="text-secondary">${fn:escapeXml(errorMessageMst)}</span>
                                    </div>
                                </div>
                                <c:if test="${needMstUpdate}">
                                    <a href="${pageContext.request.contextPath}/profile"
                                        class="btn btn-primary rounded-pill px-4 py-2 fw-bold text-nowrap"
                                        style="background: var(--accent-gradient); border: none;">
                                        <i class="bi bi-pencil-square me-1"></i> Cập Nhật MST Ngay
                                    </a>
                                </c:if>
                                <c:if test="${not empty userOwnMst}">
                                    <a href="${pageContext.request.contextPath}/invoice/lookup?type=mst&mst=${userOwnMst}"
                                        class="btn btn-success rounded-pill px-4 py-2 fw-bold text-nowrap shadow-sm">
                                        <i class="bi bi-arrow-clockwise me-1"></i> Tra Cứu MST Của Bạn
                                        (${fn:escapeXml(userOwnMst)})
                                    </a>
                                </c:if>
                            </div>
                        </c:if>

                        <!-- MST LOOKUP RESULT SECTION -->
                        <c:if test="${isMstLookup}">
                            <div class="invoice-sheet">
                                <!-- Customer Tax Business Profile Hero Banner -->
                                <div class="mst-profile-hero">
                                    <div
                                        class="d-flex justify-content-between align-items-start flex-wrap gap-4 position-relative z-2">
                                        <div>
                                            <div class="d-inline-flex align-items-center gap-2 px-3 py-1.5 rounded-pill fw-bold mb-3 shadow-none font-tech"
                                                style="background: #ecfdf5; color: #047857; border: 1.5px solid #a7f3d0; font-size: 0.84rem;">
                                                <i class="bi bi-patch-check-fill text-success"></i> MÃ SỐ THUẾ ĐÃ XÁC
                                                THỰC CHÍNH CHỦ
                                            </div>
                                            <div class="d-flex align-items-center flex-wrap gap-3 mb-3">
                                                <span class="text-secondary fs-6 fw-bold font-tech">MÃ SỐ THUẾ:</span>
                                                <span
                                                    class="mst-highlight-pill font-mono bg-light border border-slate-200 text-dark fw-bold px-3.5 py-1.5 rounded-3"
                                                    style="font-size: 1.45rem; letter-spacing: 1px;">
                                                    <i class="bi bi-qr-code text-success fs-5 me-1"></i>
                                                    ${fn:escapeXml(customerMst)}
                                                </span>
                                            </div>
                                            <div class="small d-flex align-items-center flex-wrap gap-2 text-secondary">
                                                <span
                                                    class="badge bg-light text-dark border border-slate-200 px-3 py-1.5 rounded-pill fw-semibold">
                                                    <i class="bi bi-person-fill text-primary me-1"></i>Chủ MST: <strong
                                                        class="text-dark">${fn:escapeXml(fn:trim(fn:replace(mstOwner.hoTen,
                                                        '(Khách Hàng)', '')))}</strong>
                                                </span>
                                                <span
                                                    class="badge bg-light text-dark border border-slate-200 px-3 py-1.5 rounded-pill font-mono fw-semibold">
                                                    <i class="bi bi-person-badge-fill text-primary me-1"></i>Mã KH:
                                                    <strong class="text-primary font-mono">KH${String.format("%05d",
                                                        mstOwner.maNguoiDung)}</strong>
                                                </span>
                                                <span
                                                    class="badge bg-light text-dark border border-slate-200 px-3 py-1.5 rounded-pill fw-semibold">
                                                    <i class="bi bi-envelope-at text-info me-1"></i>Email: <strong
                                                        class="text-dark">${fn:escapeXml(mstOwner.email)}</strong>
                                                </span>
                                                <span
                                                    class="badge bg-light text-dark border border-slate-200 px-3 py-1.5 rounded-pill font-mono fw-semibold">
                                                    <i class="bi bi-telephone-fill text-success me-1"></i>SĐT: <strong
                                                        class="text-dark">${fn:escapeXml(mstOwner.soDienThoai)}</strong>
                                                </span>
                                            </div>
                                        </div>
                                        <div class="text-end">
                                            <span
                                                class="badge px-3 py-2 rounded-pill font-tech d-inline-flex align-items-center gap-1.5 shadow-none"
                                                style="background: #f0fdf4; border: 1.5px solid #bbf7d0; color: #15803d; font-size: 0.82rem;">
                                                <i class="bi bi-shield-lock-fill text-success"></i> Dữ liệu bảo mật
                                                chính chủ
                                            </span>
                                            <div class="mt-3">
                                                <button type="button"
                                                    class="btn btn-sm btn-outline-secondary rounded-pill px-3.5 py-2 fw-semibold shadow-xs d-inline-flex align-items-center gap-1.5"
                                                    onclick="window.print()">
                                                    <i class="bi bi-printer text-dark"></i> In Báo Cáo Thuế
                                                </button>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- 3 Colorful Customer Info Clusters -->
                                <div class="row g-3 mb-4">
                                    <!-- Cluster 1: Customer Profile (Blue) -->
                                    <div class="col-lg-4">
                                        <div class="mst-cluster-card eff-card-3d-tilt mst-cluster-blue">
                                            <div
                                                class="mst-cluster-title text-primary d-flex justify-content-between align-items-center">
                                                <span><i class="bi bi-person-circle fs-5"></i> 1. Hồ Sơ Khách
                                                    Hàng</span>
                                                <span class="badge d-inline-flex align-items-center gap-1 font-semibold"
                                                    style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1px solid #a7f3d0 !important; font-size: 0.68rem; padding: 2px 8px; border-radius: 9999px;"><i
                                                        class="bi bi-patch-check-fill text-success"></i>Chính chủ</span>
                                            </div>
                                            <!-- Avatar Khách hàng gắn liền tài khoản -->
                                            <div
                                                class="d-flex align-items-center gap-3 mb-3 pb-2.5 border-bottom border-primary-subtle">
                                                <c:set var="mstCustAvatar"
                                                    value="${pageContext.request.contextPath}/assets/img/profile/2_datnguyen632009.jpg" />
                                                <c:if
                                                    test="${mstOwner != null and not empty mstOwner.hinhAnh and not fn:contains(mstOwner.avatarUrl, 'default-avatar')}">
                                                    <c:set var="mstCustAvatar"
                                                        value="${fn:startsWith(mstOwner.avatarUrl, 'http') ? mstOwner.avatarUrl : pageContext.request.contextPath.concat('/').concat(mstOwner.avatarUrl)}" />
                                                </c:if>
                                                <img src="${mstCustAvatar}"
                                                    class="rounded-circle shadow-xs border border-2 border-primary-subtle flex-shrink-0"
                                                    width="50" height="50"
                                                    style="width: 50px !important; height: 50px !important; object-fit: cover !important;"
                                                    alt="${fn:escapeXml(mstOwner.hoTen)}"
                                                    onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/profile/2_datnguyen.jpg';">
                                                <div>
                                                    <strong
                                                        class="text-dark fs-6 d-block">${fn:escapeXml(fn:trim(fn:replace(mstOwner.hoTen,
                                                        '(Khách Hàng)', '')))}</strong>
                                                    <span
                                                        class="badge bg-primary text-white font-mono px-2 py-0.5 rounded-pill"
                                                        style="font-size: 0.7rem;">ID: #${mstOwner != null ?
                                                        mstOwner.maNguoiDung : 2}</span>
                                                </div>
                                            </div>
                                            <div class="d-flex flex-column gap-2 small">
                                                <div>
                                                    <span class="text-secondary d-block">Họ và tên:</span>
                                                    <strong
                                                        class="text-dark fs-6">${fn:escapeXml(fn:trim(fn:replace(mstOwner.hoTen,
                                                        '(Khách Hàng)', '')))}</strong>
                                                </div>
                                                <div>
                                                    <span class="text-secondary d-block">Mã định danh khách hàng:</span>
                                                    <span
                                                        class="badge bg-primary bg-opacity-10 text-primary border border-primary-subtle px-2.5 py-1 font-mono fw-bold">
                                                        KH${String.format("%05d", mstOwner.maNguoiDung)}
                                                    </span>
                                                </div>
                                                <div>
                                                    <span class="text-secondary d-block">Căn cước công dân
                                                        (CCCD):</span>
                                                    <strong class="text-dark font-mono">${not empty mstOwner.cccd ?
                                                        fn:escapeXml(mstOwner.cccd) : '<span
                                                            class="text-muted fst-italic">Chưa cập
                                                            nhật</span>'}</strong>
                                                </div>
                                                <div class="mt-1 pt-2 border-top border-primary-subtle">
                                                    <span class="text-secondary d-block">Số điện thoại:</span>
                                                    <strong class="text-dark font-mono"><i
                                                            class="bi bi-telephone-fill text-primary me-1"></i>${fn:escapeXml(mstOwner.soDienThoai)}</strong>
                                                </div>
                                                <div>
                                                    <span class="text-secondary d-block">Email tài khoản:</span>
                                                    <span class="text-primary fw-semibold"><i
                                                            class="bi bi-envelope me-1"></i>${fn:escapeXml(mstOwner.email)}</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Cluster 2: Customer MST - Enlarge Number (Green) -->
                                    <div class="col-lg-4">
                                        <div class="mst-cluster-card eff-card-3d-tilt mst-cluster-green">
                                            <div class="mst-cluster-title text-success">
                                                <i class="bi bi-patch-check-fill fs-5"></i> 2. Mã Số Thuế Khách Hàng
                                            </div>
                                            <div class="d-flex flex-column gap-2">
                                                <span class="text-secondary small">Mã số thuế người mua (Customer
                                                    MST):</span>
                                                <div>
                                                    <span
                                                        class="font-mono fw-bold text-success d-inline-flex align-items-center gap-2 px-3 py-1.5 rounded-3 bg-white border border-2 border-success-subtle shadow-sm"
                                                        style="font-size: 1.25rem; letter-spacing: 1.5px;">
                                                        <i class="bi bi-qr-code text-success fs-5"></i>
                                                        ${fn:escapeXml(customerMst)}
                                                    </span>
                                                </div>
                                                <div
                                                    class="d-flex align-items-center gap-1.5 text-success small fw-semibold mt-1">
                                                    <i class="bi bi-shield-fill-check"></i> Trạng thái: Đã xác thực
                                                    chính chủ
                                                </div>
                                                <div class="mt-1 pt-2 border-top border-success-subtle small">
                                                    <div class="d-flex align-items-center gap-2 mb-1">
                                                        <i class="bi bi-calendar-check text-success"></i>
                                                        <span class="text-secondary">Ngày đăng ký MST:</span>
                                                        <strong class="text-dark">Đã xác thực</strong>
                                                    </div>
                                                    <div class="d-flex align-items-center gap-2">
                                                        <i class="bi bi-building text-success"></i>
                                                        <span class="text-secondary">Loại tài khoản:</span>
                                                        <span
                                                            class="badge bg-success bg-opacity-10 text-success border border-success-subtle px-2 py-1">Khách
                                                            VIP</span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <!-- Cluster 3: Contact & Address (Amber) -->
                                    <div class="col-lg-4">
                                        <div class="mst-cluster-card eff-card-3d-tilt mst-cluster-amber">
                                            <div class="mst-cluster-title" style="color: #b45309;">
                                                <i class="bi bi-geo-alt-fill fs-5"></i> 3. Liên Hệ & Giao Dịch
                                            </div>
                                            <div class="d-flex flex-column gap-2 small">
                                                <div>
                                                    <span class="text-secondary d-block">Số điện thoại liên hệ:</span>
                                                    <strong class="text-dark font-mono"><i
                                                            class="bi bi-telephone text-success me-1"></i>${fn:escapeXml(mstOwner.soDienThoai)}</strong>
                                                </div>
                                                <div>
                                                    <span class="text-secondary d-block">Email tài khoản:</span>
                                                    <strong class="text-primary"><i
                                                            class="bi bi-envelope text-primary me-1"></i>${fn:escapeXml(mstOwner.email)}</strong>
                                                </div>
                                                <div>
                                                    <span class="text-secondary d-block">Địa chỉ đăng ký:</span>
                                                    <span class="text-dark fw-medium">${not empty mstOwner.diaChi ?
                                                        fn:escapeXml(mstOwner.diaChi) : '498/6 Nguyễn Tri Phương, Đà
                                                        Nẵng'}</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- 4 Vibrant Colorful KPI Metrics Cards -->
                                <div class="row g-3 mb-4">
                                    <div class="col-lg-3 col-sm-6">
                                        <div class="kpi-card-vibrant eff-card-3d-tilt kpi-blue">
                                            <div>
                                                <div class="d-flex align-items-center justify-content-between mb-2">
                                                    <div class="kpi-icon-wrap"
                                                        style="background: #dbeafe; color: #2563eb;">
                                                        <i class="bi bi-receipt"></i>
                                                    </div>
                                                    <span
                                                        class="badge bg-primary-subtle text-primary border border-primary-subtle px-2.5 py-1 rounded-pill small">VAT
                                                        Invoice</span>
                                                </div>
                                                <div class="text-secondary small fw-semibold">Tổng Hóa Đơn VAT</div>
                                                <div class="fs-2 fw-bold font-tech text-dark my-1">
                                                    ${fn:length(mstInvoices)}</div>
                                            </div>
                                            <div class="pt-2 border-top border-primary-subtle text-muted small">
                                                Hợp lệ: <strong class="text-success">${mstHopLeCount}</strong> chứng từ
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-lg-3 col-sm-6">
                                        <div class="kpi-card-vibrant eff-card-3d-tilt kpi-red">
                                            <div>
                                                <div class="d-flex align-items-center justify-content-between mb-2">
                                                    <div class="kpi-icon-wrap"
                                                        style="background: #fee2e2; color: #dc2626;">
                                                        <i class="bi bi-cash-stack"></i>
                                                    </div>
                                                    <span
                                                        class="badge bg-danger-subtle text-danger border border-danger-subtle px-2.5 py-1 rounded-pill small">Theo
                                                        MST</span>
                                                </div>
                                                <div class="text-secondary small fw-semibold">Giá Trị Quyết Toán MST
                                                </div>
                                                <div class="fs-4 fw-bold font-tech text-danger my-1"
                                                    style="letter-spacing: -0.5px;">
                                                    <fmt:formatNumber value="${tongTienMst}" type="number"
                                                        groupingUsed="true" /> đồng
                                                </div>
                                            </div>
                                            <div class="pt-2 border-top border-danger-subtle text-muted small">
                                                Quyết toán thuế GTGT
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-lg-3 col-sm-6">
                                        <div class="kpi-card-vibrant eff-card-3d-tilt kpi-purple">
                                            <div>
                                                <div class="d-flex align-items-center justify-content-between mb-2">
                                                    <div class="kpi-icon-wrap"
                                                        style="background: #f3e8ff; color: #7c3aed;">
                                                        <i class="bi bi-bag-check"></i>
                                                    </div>
                                                    <span class="badge px-2.5 py-1 rounded-pill small"
                                                        style="background: #f3e8ff; color: #7c3aed; border: 1px solid #d8b4fe;">Đơn
                                                        Hàng</span>
                                                </div>
                                                <div class="text-secondary small fw-semibold">Tổng Đơn Đã Mua</div>
                                                <div class="fs-2 fw-bold font-tech text-dark my-1">${tongDonHang} đơn
                                                </div>
                                            </div>
                                            <div class="pt-2 border-top text-muted small"
                                                style="border-color: #e9d5ff !important;">
                                                Giao thành công: <strong class="text-success">${donThanhCong}</strong>
                                                đơn
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-lg-3 col-sm-6">
                                        <div class="kpi-card-vibrant eff-card-3d-tilt kpi-amber">
                                            <div>
                                                <div class="d-flex align-items-center justify-content-between mb-2">
                                                    <div class="kpi-icon-wrap"
                                                        style="background: #fef3c7; color: #d97706;">
                                                        <i class="bi bi-award-fill"></i>
                                                    </div>
                                                    <span class="badge px-2.5 py-1 rounded-pill small"
                                                        style="background: #fef3c7; color: #b45309; border: 1px solid #fde68a;">VIP
                                                        Thân Thiết</span>
                                                </div>
                                                <div class="text-secondary small fw-semibold">Tổng Đóng Góp Website
                                                </div>
                                                <div class="fs-4 fw-bold font-tech my-1"
                                                    style="color: #b45309; letter-spacing: -0.5px;">
                                                    <fmt:formatNumber value="${tongDongGopWebsite}" type="number"
                                                        groupingUsed="true" /> đồng
                                                </div>
                                            </div>
                                            <div class="pt-2 border-top text-muted small"
                                                style="border-color: #fde68a !important;">
                                                Doanh thu tích lũy trọn đời (CLV)
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- 1. Invoice List Table with Colorful Header Banner -->
                                <div class="table-custom-wrapper table-responsive mb-4">
                                    <div class="table-header-banner table-header-blue">
                                        <div class="d-flex align-items-center gap-2.5">
                                            <i class="bi bi-receipt-cutoff fs-5"></i>
                                            <span class="font-tech fw-bold fs-6">1. Danh Sách Hóa Đơn Điện Tử Thuộc Mã
                                                Số Thuế: ${fn:escapeXml(customerMst)}</span>
                                        </div>
                                        <span
                                            class="badge bg-white text-primary px-3 py-1.5 rounded-pill font-mono fw-bold">
                                            ${fn:length(mstInvoices)} Chứng từ
                                        </span>
                                    </div>

                                    <c:choose>
                                        <c:when test="${not empty mstInvoices}">
                                            <table class="table table-custom align-middle mb-0">
                                                <thead>
                                                    <tr>
                                                        <th style="width: 50px;">STT</th>
                                                        <th style="width: 70px;">Hình Ảnh</th>
                                                        <th>Tên Sản Phẩm</th>
                                                        <th style="width: 110px;" class="text-center">Mã SP</th>
                                                        <th style="width: 80px;">Số Lượng</th>
                                                        <th style="width: 135px;" class="text-end">Giá Gốc</th>
                                                        <th style="width: 170px;" class="text-end">Giá Sau Giảm</th>
                                                        <th style="width: 155px;" class="text-end">Thành Tiền</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach var="item"
                                                        items="${not empty mstInvoiceItems ? mstInvoiceItems : hoaDon.chiTietList}"
                                                        varStatus="status">
                                                        <tr>
                                                            <td class="text-center text-muted fw-bold">${status.index +
                                                                1}</td>
                                                            <td class="text-center">
                                                                <c:set var="finalItemImgUrl"
                                                                    value="${pageContext.request.contextPath}/${item.hinhAnh}" />
                                                                <img src="${finalItemImgUrl}"
                                                                    alt="${fn:escapeXml(item.tenSanPhamSnapshot)}"
                                                                    width="44" height="44"
                                                                    class="rounded-3 border shadow-xs"
                                                                    style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;"
                                                                    onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                            </td>
                                                            <td>
                                                                <div class="fw-bold text-dark text-nowrap-item"
                                                                    style="max-width: 280px;"
                                                                    title="${fn:escapeXml(item.tenSanPhamSnapshot)}">
                                                                    ${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                                            </td>
                                                            <td class="text-center">
                                                                <span
                                                                    class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                                            </td>
                                                            <td class="text-center fw-bold text-dark font-mono">
                                                                ${item.soLuong}</td>
                                                            <td class="text-end font-mono" style="white-space: nowrap;">
                                                                <c:choose>
                                                                    <c:when test="${item.phanTramGiam > 0}">
                                                                        <span
                                                                            class="text-muted fw-semibold text-decoration-line-through">
                                                                            <fmt:formatNumber value="${item.donGia}"
                                                                                pattern="#,##0" /> đồng
                                                                        </span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="fw-bold text-dark">
                                                                            <fmt:formatNumber value="${item.donGia}"
                                                                                pattern="#,##0" /> đồng
                                                                        </span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td class="text-end font-mono" style="white-space: nowrap;">
                                                                <c:choose>
                                                                    <c:when test="${item.phanTramGiam > 0}">
                                                                        <span class="fw-bold text-success">
                                                                            <fmt:formatNumber value="${item.giaSauGiam}"
                                                                                pattern="#,##0" /> đồng
                                                                        </span>
                                                                        <small
                                                                            class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${item.phanTramGiam}%</small>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="fw-bold text-dark">
                                                                            <fmt:formatNumber value="${item.donGia}"
                                                                                pattern="#,##0" /> đồng
                                                                        </span>
                                                                        <small
                                                                            class="badge bg-light text-secondary border ms-1"
                                                                            style="font-size: 0.72rem;">Không áp
                                                                            mã</small>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td class="text-end text-thanh-tien font-mono"
                                                                style="white-space: nowrap; color: #dc2626;">
                                                                <fmt:formatNumber value="${item.thanhTien}"
                                                                    type="number" groupingUsed="true" /> đồng
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="p-5 text-center bg-white">
                                                <i class="bi bi-info-circle text-muted fs-2 d-block mb-2"></i>
                                                <p class="mb-0 text-muted">Chưa có hóa đơn nào được phát hành gắn liền
                                                    với Mã Số Thuế <strong>${fn:escapeXml(customerMst)}</strong>.</p>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <!-- 2. Website Contribution Orders History Table with Emerald Header Banner -->
                                <div class="table-custom-wrapper table-responsive mb-4">
                                    <div class="table-header-banner table-header-emerald">
                                        <div class="d-flex align-items-center gap-2.5">
                                            <i class="bi bi-hand-thumbs-up-fill fs-5"></i>
                                            <span class="font-tech fw-bold fs-6">2. Danh Sách Đã Mua Sắm & Đóng Góp Cho
                                                Công Ty Website</span>
                                        </div>
                                        <span
                                            class="badge bg-white text-success px-3 py-1.5 rounded-pill font-mono fw-bold">
                                            ${fn:length(customerOrders)} Giao dịch
                                        </span>
                                    </div>

                                    <c:choose>
                                        <c:when test="${not empty customerOrders}">
                                            <table class="table table-custom align-middle mb-0">
                                                <thead>
                                                    <tr>
                                                        <th style="width: 50px;">STT</th>
                                                        <th style="width: 70px;">Hình Ảnh</th>
                                                        <th>Tên Sản Phẩm</th>
                                                        <th style="width: 110px;" class="text-center">Mã SP</th>
                                                        <th style="width: 80px;">Số Lượng</th>
                                                        <th style="width: 135px;" class="text-end">Giá Gốc</th>
                                                        <th style="width: 170px;" class="text-end">Giá Sau Giảm</th>
                                                        <th style="width: 155px;" class="text-end">Thành Tiền</th>
                                                    </tr>
                                                </thead>
                                                <tbody>
                                                    <c:forEach var="item"
                                                        items="${not empty customerOrderItems ? customerOrderItems : mstInvoiceItems}"
                                                        varStatus="status">
                                                        <tr>
                                                            <td class="text-center text-muted fw-bold">${status.index +
                                                                1}</td>
                                                            <td class="text-center">
                                                                <c:set var="finalItemImgUrl"
                                                                    value="${pageContext.request.contextPath}/${item.hinhAnh}" />
                                                                <img src="${finalItemImgUrl}"
                                                                    alt="${fn:escapeXml(item.tenSanPhamSnapshot)}"
                                                                    width="44" height="44"
                                                                    class="rounded-3 border shadow-xs"
                                                                    style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;"
                                                                    onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                            </td>
                                                            <td>
                                                                <div class="fw-bold text-dark text-nowrap-item"
                                                                    style="max-width: 280px;"
                                                                    title="${fn:escapeXml(item.tenSanPhamSnapshot)}">
                                                                    ${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                                            </td>
                                                            <td class="text-center">
                                                                <span
                                                                    class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                                            </td>
                                                            <td class="text-center fw-bold text-dark font-mono">
                                                                ${item.soLuong}</td>
                                                            <td class="text-end font-mono" style="white-space: nowrap;">
                                                                <c:choose>
                                                                    <c:when test="${item.phanTramGiam > 0}">
                                                                        <span
                                                                            class="text-muted fw-semibold text-decoration-line-through">
                                                                            <fmt:formatNumber value="${item.donGia}"
                                                                                pattern="#,##0" /> đồng
                                                                        </span>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="fw-bold text-dark">
                                                                            <fmt:formatNumber value="${item.donGia}"
                                                                                pattern="#,##0" /> đồng
                                                                        </span>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td class="text-end font-mono" style="white-space: nowrap;">
                                                                <c:choose>
                                                                    <c:when test="${item.phanTramGiam > 0}">
                                                                        <span class="fw-bold text-success">
                                                                            <fmt:formatNumber value="${item.giaSauGiam}"
                                                                                pattern="#,##0" /> đồng
                                                                        </span>
                                                                        <small
                                                                            class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${item.phanTramGiam}%</small>
                                                                    </c:when>
                                                                    <c:otherwise>
                                                                        <span class="fw-bold text-dark">
                                                                            <fmt:formatNumber value="${item.donGia}"
                                                                                pattern="#,##0" /> đồng
                                                                        </span>
                                                                        <small
                                                                            class="badge bg-light text-secondary border ms-1"
                                                                            style="font-size: 0.72rem;">Không áp
                                                                            mã</small>
                                                                    </c:otherwise>
                                                                </c:choose>
                                                            </td>
                                                            <td class="text-end text-thanh-tien font-mono"
                                                                style="white-space: nowrap; color: #dc2626;">
                                                                <fmt:formatNumber value="${item.thanhTien}"
                                                                    type="number" groupingUsed="true" /> đồng
                                                            </td>
                                                        </tr>
                                                    </c:forEach>
                                                </tbody>
                                            </table>
                                        </c:when>
                                        <c:otherwise>
                                            <div class="p-5 text-center bg-white">
                                                <p class="mb-0 text-muted">Chưa có giao dịch đơn hàng nào phát sinh trên
                                                    hệ thống.</p>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                                <div class="p-4 rounded-4 small shadow-sm d-flex align-items-center gap-3"
                                    style="background: linear-gradient(135deg, #f0fdf4 0%, #ecfdf5 100%); border: 1.5px solid #a7f3d0; font-size: 0.88rem; line-height: 1.6;">
                                    <i class="bi bi-shield-check text-success fs-3 flex-shrink-0"></i>
                                    <div>
                                        <strong class="text-success d-block mb-0.5">Cam kết minh bạch & Tri ân khách
                                            hàng:</strong>
                                        <span class="text-secondary">Toàn bộ lịch sử đóng góp mua hàng của Quý khách
                                            được lưu trữ an toàn và bảo mật theo chính sách quyền riêng tư. BADMINTON
                                            SHOP
                                            trân trọng cảm ơn sự đồng hành và đóng góp quý báu của Quý khách
                                            cho sự phát triển của công ty!</span>
                                    </div>
                                </div>
                            </div>
                        </c:if>

                        <!-- MST Guide Feature Cards when not searched yet -->
                        <c:if test="${!isMstLookup and activeTab == 'mst' and empty errorMessageMst}">
                            <div class="row g-4 mb-5">
                                <div class="col-md-4">
                                    <div class="mst-cluster-card eff-card-3d-tilt mst-cluster-blue p-4">
                                        <div
                                            class="d-inline-flex p-3 rounded-4 bg-primary bg-opacity-10 text-primary fs-3 mb-3">
                                            <i class="bi bi-receipt"></i>
                                        </div>
                                        <h5 class="font-tech fw-bold text-dark">Tra Cứu Hóa Đơn VAT</h5>
                                        <p class="text-muted small mb-0">Hệ thống tự động liên kết toàn bộ hóa đơn bán
                                            hàng điện tử phát hành cho Mã Số Thuế của Quý khách theo chuẩn Tổng Cục
                                            Thuế.</p>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="mst-cluster-card eff-card-3d-tilt mst-cluster-green p-4">
                                        <div
                                            class="d-inline-flex p-3 rounded-4 bg-success bg-opacity-10 text-success fs-3 mb-3">
                                            <i class="bi bi-shield-check"></i>
                                        </div>
                                        <h5 class="font-tech fw-bold text-dark">Bảo Mật Chống IDOR</h5>
                                        <p class="text-muted small mb-0">Dữ liệu thuế được mã hóa và bảo mật nghiêm
                                            ngặt. Mỗi khách hàng chỉ xem được hóa đơn gắn với MST chính chủ đã xác thực.
                                        </p>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <div class="mst-cluster-card eff-card-3d-tilt mst-cluster-amber p-4">
                                        <div
                                            class="d-inline-flex p-3 rounded-4 bg-warning bg-opacity-10 text-warning fs-3 mb-3">
                                            <i class="bi bi-award"></i>
                                        </div>
                                        <h5 class="font-tech fw-bold text-dark">Tích Lũy Doanh Số Thành Viên</h5>
                                        <p class="text-muted small mb-0">Theo dõi tổng giá trị mua hàng và đóng góp tích
                                            lũy cho BADMINTON SHOP để nhận chiết khấu và quyền lợi thành viên.</p>
                                    </div>
                                </div>
                            </div>
                        </c:if>

                        <!-- SINGLE INVOICE RESULT SHEET -->
                        <c:if test="${hoaDon != null}">
                            <div class="d-flex justify-content-between align-items-center mb-4 no-print">
                                <span
                                    class="badge bg-success bg-opacity-10 text-success border border-success-subtle px-4 py-2.5 rounded-pill fw-bold"
                                    style="font-size: 0.9rem;">
                                    <i class="bi bi-check-circle-fill me-1.5"></i> Hóa đơn hợp lệ đã được xác thực thành
                                    công trên hệ thống
                                </span>
                                <div class="d-flex gap-2">
                                    <a href="${pageContext.request.contextPath}/invoice/lookup/docx?code=${hoaDon.maTraCuu}"
                                        class="btn btn-primary rounded-pill px-4 py-2.5 fw-bold shadow-sm d-inline-flex align-items-center gap-2 small"
                                        title="Tải văn bản Microsoft Word (.docx) chuẩn quốc tế">
                                        <i class="bi bi-file-earmark-word-fill"></i> Tải File Word (.DOCX)
                                    </a>
                                    <button type="button"
                                        class="btn btn-dark rounded-pill px-4 py-2.5 fw-bold shadow-sm d-inline-flex align-items-center gap-2 small"
                                        onclick="window.print()">
                                        <i class="bi bi-printer-fill"></i> In Hóa Đơn / Xuất PDF
                                    </button>
                                </div>
                            </div>

                            <div class="invoice-sheet">
                                <!-- Top Header: Seller Info & Invoice Meta -->
                                <div class="row border-bottom pb-4 mb-4 g-4 align-items-start">
                                    <div class="col-lg-7">
                                        <div class="seller-cluster-box">
                                            <div class="d-inline-flex align-items-center gap-2 bg-dark text-white px-3.5 py-1.5 rounded-2 fw-bold mb-3 shadow-sm font-tech"
                                                style="font-size: 0.84rem;">
                                                <i class="bi bi-lightning-charge-fill text-warning"></i> BADMINTON SHOP
                                                PRO &amp; ACADEMY
                                            </div>
                                            <h3 class="font-tech fw-bold text-dark mb-3"
                                                style="font-size: 1.6rem; word-break: break-word;"
                                                title="${fn:escapeXml(hoaDon.tenNguoiBan)}">
                                                ${fn:escapeXml(hoaDon.tenNguoiBan)}
                                            </h3>
                                            <div class="text-secondary small d-flex flex-column gap-2"
                                                style="font-size: 0.94rem;">
                                                <div><i class="bi bi-card-text text-success me-2"></i><strong
                                                        class="text-dark">Mã số thuế:</strong>
                                                    ${fn:escapeXml(hoaDon.maSoThueNguoiBan)}</div>
                                                <div style="word-break: break-word;"><i
                                                        class="bi bi-geo-alt-fill text-danger me-2"></i><strong
                                                        class="text-dark">Địa chỉ:</strong>
                                                    ${fn:escapeXml(hoaDon.diaChiNguoiBan)}</div>
                                                <div><i class="bi bi-telephone-fill text-success me-2"></i><strong
                                                        class="text-dark">Hotline:</strong>
                                                    ${fn:escapeXml(hoaDon.soDienThoaiNguoiBan)}</div>
                                                <div><i class="bi bi-envelope-fill text-primary me-2"></i><strong
                                                        class="text-dark">Email:</strong> <span
                                                        class="text-primary">${fn:escapeXml(hoaDon.emailNguoiBan)}</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-lg-5">
                                        <div class="text-lg-end">
                                            <h2 class="font-tech fw-bold text-primary mb-3"
                                                style="font-size: 2rem; letter-spacing: -0.5px;">HÓA ĐƠN ĐIỆN TỬ</h2>
                                            <div class="meta-pill text-start small shadow-sm">
                                                <div class="info-grid-row">
                                                    <span class="text-muted fw-medium">Mẫu số / Ký hiệu:</span>
                                                    <strong class="text-dark">${fn:escapeXml(hoaDon.mauSo)} /
                                                        ${fn:escapeXml(hoaDon.kyHieu)}</strong>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted fw-medium">Số hóa đơn:</span>
                                                    <strong
                                                        class="text-primary">${fn:escapeXml(hoaDon.soHoaDon)}</strong>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted fw-medium">Mã tra cứu:</span>
                                                    <strong
                                                        class="text-danger font-tech">${fn:escapeXml(hoaDon.maTraCuu)}</strong>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted fw-medium">Ngày lập:</span>
                                                    <strong class="text-dark">
                                                        <fmt:formatDate value="${hoaDon.ngayLap}"
                                                            pattern="dd/MM/yyyy HH:mm:ss" timeZone="Asia/Ho_Chi_Minh" />
                                                    </strong>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <!-- Customer & Payment Details (7-5 Split for Optimal Spacing) -->
                                <div class="row g-4 mb-4">
                                    <div class="col-lg-7">
                                        <div class="info-card-box customer-cluster-box">
                                            <h6 class="font-tech text-uppercase fw-bold text-dark mb-3 border-bottom pb-3 d-flex align-items-center gap-2"
                                                style="font-size: 0.95rem; border-color: #bfdbfe !important;">
                                                <i class="bi bi-person-circle text-primary fs-5"></i> Thông Tin Khách
                                                Hàng
                                            </h6>
                                            <!-- Avatar Khách hàng gắn với ID -->
                                            <div class="d-flex align-items-center gap-3 mb-3 pb-2.5 border-bottom">
                                                <c:set var="lookCustAvatar"
                                                    value="${pageContext.request.contextPath}/assets/img/profile/2_datnguyen632009.jpg" />
                                                <c:if
                                                    test="${invoiceCustomer != null and not empty invoiceCustomer.hinhAnh and not fn:contains(invoiceCustomer.avatarUrl, 'default-avatar')}">
                                                    <c:set var="lookCustAvatar"
                                                        value="${fn:startsWith(invoiceCustomer.avatarUrl, 'http') ? invoiceCustomer.avatarUrl : pageContext.request.contextPath.concat('/').concat(invoiceCustomer.avatarUrl)}" />
                                                </c:if>
                                                <img src="${lookCustAvatar}"
                                                    class="rounded-circle shadow-xs border border-2 border-primary-subtle flex-shrink-0"
                                                    width="52" height="52"
                                                    style="width: 52px !important; height: 52px !important; object-fit: cover !important;"
                                                    alt="${fn:escapeXml(hoaDon.tenKhachHang)}"
                                                    onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/profile/2_datnguyen.jpg';">
                                                <div>
                                                    <h6 class="mb-0 fw-bold text-dark">
                                                        ${fn:escapeXml(hoaDon.tenKhachHang)}</h6>
                                                    <div class="d-flex align-items-center gap-1.5 mt-1">
                                                        <span
                                                            class="badge bg-primary text-white font-mono px-2 py-0.5 rounded-pill"
                                                            style="font-size: 0.7rem;">ID: #${hoaDon.maNguoiDung != null
                                                            ? hoaDon.maNguoiDung : 2}</span>
                                                        <span
                                                            class="badge d-inline-flex align-items-center gap-1 font-semibold"
                                                            style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1.5px solid #a7f3d0 !important; font-size: 0.72rem; padding: 2px 8px; border-radius: 9999px;"><i
                                                                class="bi bi-patch-check-fill text-success"></i>Tài
                                                            khoản xác thực</span>
                                                    </div>
                                                </div>
                                            </div>
                                            <div class="small d-flex flex-column gap-2.5" style="font-size: 0.94rem;">
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 110px;">Họ tên:</span>
                                                    <strong class="text-dark"
                                                        style="word-break: break-word;">${fn:escapeXml(hoaDon.tenKhachHang)}</strong>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 110px;">Mã khách
                                                        hàng:</span>
                                                    <span
                                                        class="badge bg-primary bg-opacity-10 text-primary border border-primary-subtle px-2.5 py-1 fw-bold">${fn:escapeXml(hoaDon.maKhachHang)}</span>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 110px;">Số điện
                                                        thoại:</span>
                                                    <strong
                                                        class="text-dark">${fn:escapeXml(hoaDon.soDienThoaiKhachHang)}</strong>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 110px;">Email:</span>
                                                    <strong class="text-dark"
                                                        style="word-break: break-word;">${fn:escapeXml(hoaDon.emailKhachHang)}</strong>
                                                </div>
                                                <div class="info-grid-row" style="align-items: flex-start;">
                                                    <span class="text-muted"
                                                        style="min-width: 110px; padding-top: 2px;">Địa chỉ:</span>
                                                    <span class="text-dark fw-medium"
                                                        style="word-break: break-word; white-space: normal; line-height: 1.55;">${fn:escapeXml(hoaDon.diaChiKhachHang)}</span>
                                                </div>
                                                <c:if test="${not empty hoaDon.cccd}">
                                                    <div class="info-grid-row">
                                                        <span class="text-muted" style="min-width: 110px;">Số
                                                            CCCD:</span>
                                                        <strong class="text-dark">${fn:escapeXml(hoaDon.cccd)}</strong>
                                                    </div>
                                                </c:if>
                                                <c:if test="${not empty hoaDon.maSoThueKhachHang}">
                                                    <div class="info-grid-row">
                                                        <span class="text-muted" style="min-width: 110px;">Mã số
                                                            thuế:</span>
                                                        <span
                                                            class="font-mono fw-bold text-primary px-2.5 py-1 rounded-2 bg-primary bg-opacity-10 border border-primary-subtle"
                                                            style="font-size: 1.08rem; letter-spacing: 1px;">
                                                            <i
                                                                class="bi bi-shield-check me-1"></i>${fn:escapeXml(hoaDon.maSoThueKhachHang)}
                                                        </span>
                                                    </div>
                                                </c:if>
                                            </div>
                                        </div>
                                    </div>

                                    <div class="col-lg-5">
                                        <div class="info-card-box payment-cluster-box ms-lg-auto">
                                            <h6 class="font-tech text-uppercase fw-bold text-dark mb-3 border-bottom pb-3 d-flex align-items-center gap-2"
                                                style="font-size: 0.95rem; border-color: #fde68a !important;">
                                                <i class="bi bi-shield-check text-warning fs-5"></i> THÔNG TIN THANH
                                                TOÁN
                                            </h6>
                                            <div class="small d-flex flex-column gap-2" style="font-size: 0.88rem;">
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Mã đơn
                                                        hàng:</span>
                                                    <strong class="text-dark font-mono">#${hoaDon.maDonHang}</strong>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Mã giao dịch
                                                        (Ref):</span>
                                                    <span
                                                        class="badge bg-light text-primary border font-mono px-2 py-0.5 fw-bold">MBB-${hoaDon.maDonHang}-${fn:replace(hoaDon.soHoaDon,
                                                        '/', '')}</span>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Phương thức thanh
                                                        toán :</span>
                                                    <span
                                                        class="badge bg-warning bg-opacity-10 text-dark border border-warning-subtle px-2.5 py-1 fw-bold">${fn:escapeXml(hoaDon.phuongThucThanhToan)}</span>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Trạng
                                                        thái:</span>
                                                    <span
                                                        class="badge bg-success bg-opacity-10 text-success border border-success-subtle px-2.5 py-1 fw-bold"><i
                                                            class="bi bi-check-circle-fill me-1"></i>Đã thanh
                                                        toán</span>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Ngân hàng
                                                        nhận:</span>
                                                    <strong class="text-dark">MBBank (Quân Đội)</strong>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Số tài khoản
                                                        nhận:</span>
                                                    <strong class="text-dark font-mono">0914340309</strong>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Chủ tài
                                                        khoản:</span>
                                                    <span class="text-dark fw-bold">NGUYEN TIEN DAT</span>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Thời gian xác
                                                        nhận:</span>
                                                    <span class="text-secondary font-mono">
                                                        <fmt:formatDate value="${hoaDon.ngayLap}"
                                                            pattern="dd/MM/yyyy HH:mm:ss" />
                                                    </span>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Cổng thanh
                                                        toán:</span>
                                                    <span class="text-dark fw-medium">MB SmartPay / Napas 247</span>
                                                </div>
                                                <div class="info-grid-row">
                                                    <span class="text-muted" style="min-width: 130px;">Hệ thống:</span>
                                                    <span class="text-muted fw-medium">BADMINTON SHOP Enterprise
                                                        Engine</span>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Product Table with Grid Lines & Ruby Red Highlighted Amount -->
                            <div class="table-custom-wrapper table-responsive mb-4">
                                <table class="table table-custom align-middle mb-0">
                                    <thead>
                                        <tr>
                                            <th style="width: 50px;">STT</th>
                                            <th style="width: 70px;">Hình Ảnh</th>
                                            <th>Tên Sản Phẩm</th>
                                            <th style="width: 110px;" class="text-center">Mã SP</th>
                                            <th style="width: 80px;">Số Lượng</th>
                                            <th style="width: 135px;" class="text-end">Giá Gốc</th>
                                            <th style="width: 170px;" class="text-end">Giá Sau Giảm</th>
                                            <th style="width: 155px;" class="text-end">Thành Tiền</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach var="item"
                                            items="${not empty mstInvoiceItems ? mstInvoiceItems : hoaDon.chiTietList}"
                                            varStatus="status">
                                            <tr>
                                                <td class="text-center text-muted fw-bold">${status.index + 1}</td>
                                                <td class="text-center">
                                                    <c:set var="finalItemImgUrl"
                                                        value="${pageContext.request.contextPath}/${item.hinhAnh}" />
                                                    <img src="${finalItemImgUrl}"
                                                        alt="${fn:escapeXml(item.tenSanPhamSnapshot)}" width="44"
                                                        height="44" class="rounded-3 border shadow-xs"
                                                        style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;"
                                                        onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                                </td>
                                                <td>
                                                    <div class="fw-bold text-dark text-nowrap-item"
                                                        style="max-width: 280px;"
                                                        title="${fn:escapeXml(item.tenSanPhamSnapshot)}">
                                                        ${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                                </td>
                                                <td class="text-center">
                                                    <span
                                                        class="badge bg-light text-secondary border px-2.5 py-1 fw-medium font-mono">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                                </td>
                                                <td class="text-center fw-bold text-dark font-mono">${item.soLuong}</td>
                                                <td class="text-end font-mono" style="white-space: nowrap;">
                                                    <c:choose>
                                                        <c:when test="${item.phanTramGiam > 0}">
                                                            <span
                                                                class="text-muted fw-semibold text-decoration-line-through">
                                                                <fmt:formatNumber value="${item.donGia}"
                                                                    pattern="#,##0" /> đồng
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="fw-bold text-dark">
                                                                <fmt:formatNumber value="${item.donGia}"
                                                                    pattern="#,##0" /> đồng
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end font-mono" style="white-space: nowrap;">
                                                    <c:choose>
                                                        <c:when test="${item.phanTramGiam > 0}">
                                                            <span class="fw-bold text-success">
                                                                <fmt:formatNumber value="${item.giaSauGiam}"
                                                                    pattern="#,##0" /> đồng
                                                            </span>
                                                            <small
                                                                class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${item.phanTramGiam}%</small>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-light text-secondary border px-2.5 py-1 rounded-pill font-mono" style="font-size: 0.78rem;">Không áp mã</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-end text-thanh-tien font-mono"
                                                    style="white-space: nowrap; color: #dc2626;">
                                                    <fmt:formatNumber value="${item.thanhTien}" type="number"
                                                        groupingUsed="true" /> đồng
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>

                            <!-- Totals & Summary -->
                            <div class="row align-items-center mb-4 g-4">
                                <div class="col-lg-6">
                                    <div
                                        class="p-4 bg-success bg-opacity-10 border border-success-subtle rounded-4 text-success small mb-3 d-flex align-items-center gap-3 shadow-sm">
                                        <i class="bi bi-patch-check-fill fs-2 flex-shrink-0"></i>
                                        <div><strong class="font-tech d-block mb-0.5">HÓA ĐƠN HỢP LỆ VÀ ĐÃ XÁC
                                                THỰC</strong><span class="opacity-75" style="font-size: 0.86rem;">Chứng
                                                từ ghi nhận trực tiếp trên hệ
                                                thống thương mại điện tử.</span></div>
                                    </div>
                                    <div class="text-muted small px-1">
                                        Cảm ơn Quý khách <strong
                                            class="text-dark">${fn:escapeXml(hoaDon.tenKhachHang)}</strong> đã đồng
                                        hành cùng BADMINTON SHOP!
                                    </div>
                                </div>

                                <div class="col-lg-6">
                                    <div class="total-summary-box">
                                        <div class="info-grid-row">
                                            <span class="text-muted fw-medium">Tiền hàng:</span>
                                            <strong class="text-dark">
                                                <fmt:formatNumber value="${hoaDon.tongTienHang}" type="number"
                                                    groupingUsed="true" /> đồng
                                            </strong>
                                        </div>
                                        <div class="info-grid-row">
                                            <span class="text-muted fw-medium">Giảm giá:</span>
                                            <strong class="text-danger">-
                                                <fmt:formatNumber value="${hoaDon.tienGiam}" type="number"
                                                    groupingUsed="true" /> đồng
                                            </strong>
                                        </div>
                                        <div class="info-grid-row">
                                            <span class="text-muted fw-medium">Phí vận chuyển:</span>
                                            <strong class="text-success">Miễn phí</strong>
                                        </div>
                                        <div
                                            class="d-flex justify-content-between align-items-center pt-3 mt-2 border-top border-secondary-subtle">
                                            <span class="font-tech fw-bold text-dark fs-6">TỔNG THANH TOÁN:</span>
                                            <span class="font-tech fw-bold fs-3 text-danger">
                                                <fmt:formatNumber value="${hoaDon.tongThanhToan}" type="number"
                                                    groupingUsed="true" /> đồng
                                            </span>
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Signatures & Official Stamps -->
                            <div class="row pt-4 pb-3 border-top g-4 my-2">
                                <div class="col-md-6 text-center">
                                    <div class="fw-bold text-dark fs-6 font-tech">NGƯỜI MUA HÀNG</div>
                                    <div class="text-muted small fst-italic mb-2">(Ký và ghi rõ họ tên)</div>
                                    <div class="official-blue-stamp">
                                        <div class="stamp-inner-border">
                                            <div class="blue-stamp-header">
                                                ✦ ${fn:escapeXml(hoaDon.tenKhachHang)} ✦
                                            </div>
                                            <div class="blue-stamp-status">ĐÃ XÁC NHẬN</div>
                                            <div class="blue-stamp-stars">★ ★ ★</div>
                                            <div class="blue-stamp-sub">NGƯỜI MUA ĐÃ KÝ ĐẦY ĐỦ</div>
                                            <div class="blue-stamp-meta">
                                                KH: ${fn:escapeXml(hoaDon.maKhachHang)}
                                            </div>
                                            <c:if test="${not empty hoaDon.soDienThoaiKhachHang}">
                                                <div class="blue-stamp-meta">
                                                    SĐT: ${fn:escapeXml(hoaDon.soDienThoaiKhachHang)}
                                                </div>
                                            </c:if>
                                            <div class="blue-stamp-cert font-mono">
                                                <i class="bi bi-check-circle-fill me-1"></i>ĐÃ THANH TOÁN HỢP LỆ
                                            </div>
                                        </div>
                                    </div>
                                    <div class="fw-bold text-dark mt-2 small font-tech">
                                        ${fn:escapeXml(hoaDon.tenKhachHang)}</div>
                                </div>
                                <div class="col-md-6 text-center">
                                    <div class="fw-bold text-dark fs-6 font-tech">ĐẠI DIỆN NGƯỜI BÁN HÀNG</div>
                                    <div class="text-muted small fst-italic mb-2">(Đã ký điện tử &amp; đóng dấu số)
                                    </div>
                                    <div class="official-red-stamp">
                                        <div class="stamp-inner-border">
                                            <div class="stamp-company-header">
                                                ★ CÔNG TY TNHH THỂ THAO BADMINTON SHOP PRO ★
                                            </div>
                                            <div class="stamp-main-status">
                                                <c:choose>
                                                    <c:when
                                                        test="${hoaDon.trangThai == 'Đã duyệt' or hoaDon.trangThai == 'Đã phát hành'}">
                                                        ĐÃ DUYỆT THÀNH CÔNG
                                                    </c:when>
                                                    <c:otherwise>
                                                        ĐÃ KÝ ĐIỆN TỬ
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                            <div class="stamp-stars">★ ★ ★</div>
                                            <div class="stamp-sub-text">CHỨNG THỰC ĐIỆN TỬ HỢP LỆ</div>
                                            <div class="stamp-meta">
                                                MST: ${fn:escapeXml(hoaDon.maSoThueNguoiBan)}
                                            </div>
                                            <div class="stamp-date">
                                                Ký ngày:
                                                <fmt:formatDate value="${hoaDon.ngayLap}" pattern="dd/MM/yyyy HH:mm"
                                                    timeZone="Asia/Ho_Chi_Minh" />
                                            </div>
                                            <div class="stamp-cert font-mono">
                                                SHA-256: CERT-
                                                <fmt:formatDate value="${hoaDon.ngayLap}" pattern="yyyyMMdd" />-OK
                                            </div>
                                        </div>
                                    </div>
                                    <div class="fw-bold text-dark mt-2 font-tech">
                                        ${fn:escapeXml(hoaDon.tenNguoiBan)}</div>
                                </div>
                            </div>

                            <!-- Disclaimer -->
                            <div class="p-4 bg-light rounded-4 border text-muted small shadow-sm"
                                style="font-size: 0.85rem; line-height: 1.6;">
                                <i class="bi bi-info-circle-fill me-1.5 text-primary"></i><strong>Lưu ý:</strong>
                                Hóa đơn phát hành xác nhận giao dịch thương mại điện tử chính thức từ BADMINTON SHOP,
                                khởi tạo từ hệ thống quản lý bán hàng điện tử có đối soát cơ sở dữ liệu.
                            </div>
                    </div>
                    </c:if>
                    </div>

                    <jsp:include page="/views/layout/footer_v1.jsp" />
                    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js">
                        // Notification for successful payment and sync to order history
                        document.addEventListener('DOMContentLoaded', function () {
                            const urlParams = new URLSearchParams(window.location.search);
                            if (urlParams.get('paymentSuccess') === 'true' || urlParams.get('status') === 'success') {
                                const toastBox = document.createElement('div');
                                toastBox.className = 'position-fixed bottom-0 end-0 p-4';
                                toastBox.style.zIndex = '1090';
                                toastBox.innerHTML = `
                    <div class="toast show align-items-center text-white bg-success border-0 shadow-lg rounded-4 p-2" role="alert">
                        <div class="d-flex">
                            <div class="toast-body d-flex align-items-center gap-2">
                                <i class="bi bi-check-circle-fill fs-4 text-white"></i>
                                <div>
                                    <strong class="d-block">Thanh toán & Xác nhận thành công!</strong>
                                    <small>Hóa đơn đã được đồng bộ vào Lịch sử đơn hàng của bạn.</small>
                                </div>
                            </div>
                            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
                        </div>
                    </div>
                `;
                                document.body.appendChild(toastBox);
                            }
                        });

                    </script>
                    <c:if test="${hoaDon != null}">
                        <script>
                            function downloadLookupInvoiceDoc() {
                                window.location.href = '${pageContext.request.contextPath}/invoice/lookup/docx?code=${hoaDon.maTraCuu}';
                            }

                            // Notification for successful payment and sync to order history
                            document.addEventListener('DOMContentLoaded', function () {
                                const urlParams = new URLSearchParams(window.location.search);
                                if (urlParams.get('paymentSuccess') === 'true' || urlParams.get('status') === 'success') {
                                    const toastBox = document.createElement('div');
                                    toastBox.className = 'position-fixed bottom-0 end-0 p-4';
                                    toastBox.style.zIndex = '1090';
                                    toastBox.innerHTML = `
                    <div class="toast show align-items-center text-white bg-success border-0 shadow-lg rounded-4 p-2" role="alert">
                        <div class="d-flex">
                            <div class="toast-body d-flex align-items-center gap-2">
                                <i class="bi bi-check-circle-fill fs-4 text-white"></i>
                                <div>
                                    <strong class="d-block">Thanh toán & Xác nhận thành công!</strong>
                                    <small>Hóa đơn đã được đồng bộ vào Lịch sử đơn hàng của bạn.</small>
                                </div>
                            </div>
                            <button type="button" class="btn-close btn-close-white me-2 m-auto" data-bs-dismiss="toast"></button>
                        </div>
                    </div>
                `;
                                    document.body.appendChild(toastBox);
                                }
                            });

                        </script>
                    </c:if>
                </body>

                </html>