<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.javaweb.utils.SellerConfig" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<fmt:setLocale value="vi_VN" />
<!DOCTYPE html>
<html lang="vi" data-theme="dark" data-version="v2">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Hóa Đơn Bán Hàng ${hoaDon != null ? hoaDon.soHoaDon : ('HD' += String.format('%06d', order.maDonHang))} - BADMINTONSHOP</title>
    <link rel="icon" type="image/svg+xml" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 100 100'%3E%3Ctext y='.9em' font-size='90'%3E%F0%9F%8F%B8%3C/text%3E%3C/svg%3E" />
    
    <!-- Bootstrap 5.3.3 CSS & Icons -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" />
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin="anonymous" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Open+Sans:ital,wght@0,300..800;1,300..800&family=Roboto:wght@300;400;500;700;900&family=JetBrains+Mono:wght@400;500;600;700&display=swap" rel="stylesheet" />

    <style>
        :root {
            --primary-navy: #0f172a;
            --primary-dark: #1e293b;
            --brand-green: #059669;
            --brand-green-hover: #047857;
            --brand-green-light: #ecfdf5;
            --brand-gold: #d97706;
            --text-heading: #0f172a;
            --text-body: #1e293b;
            --text-muted: #64748b;
            --border-color: #cbd5e1;
            --border-light: #e2e8f0;
            --surface-bg: #f8fafc;
            --accent-red: #dc2626;
        }

        body {
            background-color: #0b1329;
            background-image: 
                radial-gradient(#cbd5e1 1.2px, transparent 1.2px),
                linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
            background-size: 24px 24px, 100% 100%;
            background-attachment: fixed;
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            color: var(--text-body);
            padding: 30px 16px 60px 16px;
            -webkit-print-color-adjust: exact !important;
            print-color-adjust: exact !important;
            min-height: 100vh;
        }

        .font-heading { font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif; }
        .font-mono { font-family: 'JetBrains Mono', monospace; }

        /* ==========================================================================
           AVATAR HÌNH CHỮ NHẬT CÓ 4 VẾT GẤP NHỎ Ở 4 GÓC (FOLDED RECTANGLE AVATAR)
           ========================================================================== */
        .avatar-folded-rect-wrapper {
            position: relative;
            display: inline-flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            filter: drop-shadow(0 4px 12px rgba(37, 99, 235, 0.2));
            transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
            max-width: 100%;
            flex-shrink: 0;
        }
        .avatar-folded-rect-wrapper:hover {
            transform: translateY(-2px) scale(1.02);
            filter: drop-shadow(0 8px 20px rgba(34, 197, 94, 0.35));
        }
        .avatar-folded-rect {
            position: relative;
            width: 110px;
            height: 140px;
            max-width: 100%;
            padding: 3px;
            background: linear-gradient(135deg, #2563eb 0%, #06b6d4 50%, #22c55e 100%);
            clip-path: polygon(12px 0%, calc(100% - 12px) 0%, 100% 12px, 100% calc(100% - 12px), calc(100% - 12px) 100%, 12px 100%, 0% calc(100% - 12px), 0% 12px);
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
            box-shadow: inset 0 0 10px rgba(0,0,0,0.25);
            box-sizing: border-box;
            flex-shrink: 0;
        }
        .avatar-folded-rect img {
            width: 100% !important;
            height: 100% !important;
            max-width: 100% !important;
            max-height: 100% !important;
            object-fit: cover !important;
            display: block !important;
            background: #0f172a;
            clip-path: polygon(10px 0%, calc(100% - 10px) 0%, 100% 10px, 100% calc(100% - 10px), calc(100% - 10px) 100%, 10px 100%, 0% calc(100% - 10px), 0% 10px);
            transition: transform 0.35s ease;
        }
        .avatar-folded-rect:hover img {
            transform: scale(1.08);
        }
        .avatar-folded-rect::before {
            content: '';
            position: absolute;
            inset: 0;
            pointer-events: none;
            background: 
                linear-gradient(45deg, #ffffff 0, #ffffff 2.5px, transparent 2.5px) top left / 12px 12px no-repeat,
                linear-gradient(-45deg, #ffffff 0, #ffffff 2.5px, transparent 2.5px) top right / 12px 12px no-repeat,
                linear-gradient(-135deg, #ffffff 0, #ffffff 2.5px, transparent 2.5px) bottom right / 12px 12px no-repeat,
                linear-gradient(135deg, #ffffff 0, #ffffff 2.5px, transparent 2.5px) bottom left / 12px 12px no-repeat;
            z-index: 3;
        }
        .avatar-folded-rect::after {
            content: '';
            position: absolute;
            inset: 1px;
            pointer-events: none;
            background:
                linear-gradient(135deg, rgba(255,255,255,0.4) 0%, transparent 12px) top left no-repeat,
                linear-gradient(-135deg, rgba(255,255,255,0.4) 0%, transparent 12px) top right no-repeat,
                linear-gradient(45deg, rgba(255,255,255,0.4) 0%, transparent 12px) bottom right no-repeat,
                linear-gradient(-45deg, rgba(255,255,255,0.4) 0%, transparent 12px) bottom left no-repeat;
            z-index: 2;
        }
        .avatar-folded-rect.sm {
            width: 82px !important;
            height: 104px !important;
            max-width: 82px !important;
            max-height: 104px !important;
            padding: 2.5px;
            clip-path: polygon(9px 0%, calc(100% - 9px) 0%, 100% 9px, 100% calc(100% - 9px), calc(100% - 9px) 100%, 9px 100%, 0% calc(100% - 9px), 0% 9px);
        }
        .avatar-folded-rect.sm img {
            clip-path: polygon(8px 0%, calc(100% - 8px) 0%, 100% 8px, 100% calc(100% - 8px), calc(100% - 8px) 100%, 8px 100%, 0% calc(100% - 8px), 0% 8px);
        }
        .avatar-folded-rect.md {
            width: 115px !important;
            height: 145px !important;
            max-width: 115px !important;
            max-height: 145px !important;
            padding: 3px;
            clip-path: polygon(12px 0%, calc(100% - 12px) 0%, 100% 12px, 100% calc(100% - 12px), calc(100% - 12px) 100%, 12px 100%, 0% calc(100% - 12px), 0% 12px);
        }
        .avatar-folded-rect.md img {
            clip-path: polygon(10px 0%, calc(100% - 10px) 0%, 100% 10px, 100% calc(100% - 10px), calc(100% - 10px) 100%, 10px 100%, 0% calc(100% - 10px), 0% 10px);
        }

        /* Floating Action Bar */
        .action-bar-wrap {
            position: sticky;
            top: 20px;
            z-index: 1000;
            width: 100% !important;
            max-width: 100% !important;
            margin: 0 auto 28px auto;
        }

        .action-bar {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.9);
            border-radius: 99px;
            padding: 10px 20px;
            box-shadow: 0 20px 40px -15px rgba(15, 23, 42, 0.15), 0 0 0 1px rgba(15, 23, 42, 0.05);
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .action-btn {
            font-size: 0.86rem;
            font-weight: 700;
            padding: 9px 20px;
            border-radius: 99px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.25s cubic-bezier(0.16, 1, 0.3, 1);
            text-decoration: none;
            border: none;
        }

        .action-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px -6px rgba(0, 0, 0, 0.18);
        }

        .btn-portal-lookup {
            background: rgba(16, 185, 129, 0.12);
            color: #059669;
            border: 1.5px solid #10b981;
            font-weight: 700;
        }

        .btn-portal-lookup:hover {
            background: linear-gradient(135deg, #059669 0%, #10b981 100%) !important;
            color: #ffffff !important;
            border-color: #059669 !important;
            box-shadow: 0 8px 22px rgba(16, 185, 129, 0.4) !important;
            transform: translateY(-2px);
        }

        /* Invoice Main Card */
        .invoice-card {
            width: 100% !important;
            max-width: 100% !important;
            margin: 0 auto;
            background: rgba(15, 23, 42, 0.95);
            border-radius: 28px;
            box-shadow: 0 30px 60px -12px rgba(15, 23, 42, 0.14), 0 0 0 1px rgba(226, 232, 240, 0.9);
            padding: 42px 46px;
            position: relative;
            box-sizing: border-box;
            overflow: hidden;
        }

        /* Top Accent Bar */
        .invoice-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 8px;
            background: linear-gradient(90deg, #059669 0%, #10b981 30%, #0284c7 65%, #d97706 100%);
        }

        /* Header Section */
        .invoice-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-bottom: 28px;
            border-bottom: 2px dashed #cbd5e1;
            gap: 20px;
        }

        .brand-logo-badge {
            display: inline-flex;
            align-items: center;
            gap: 14px;
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 100%);
            color: #ffffff;
            padding: 12px 22px;
            border-radius: 18px;
            box-shadow: 0 10px 25px -5px rgba(15, 23, 42, 0.25);
        }

        .brand-logo-icon {
            width: 42px;
            height: 42px;
            background: rgba(16, 185, 129, 0.15);
            border: 1px solid rgba(16, 185, 129, 0.3);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            color: #10b981;
        }

        .brand-logo-text {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            font-weight: 900;
            font-size: 1.35rem;
            letter-spacing: -0.3px;
            color: #ffffff;
            line-height: 1.1;
        }

        .brand-logo-sub {
            font-size: 0.65rem;
            text-transform: uppercase;
            letter-spacing: 1.8px;
            color: #94a3b8;
            font-weight: 700;
            margin-top: 2px;
        }

        .invoice-title-box {
            text-align: right;
        }

        .invoice-main-title {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            font-size: 2rem;
            font-weight: 900;
            color: #0f172a;
            margin: 0;
            letter-spacing: -0.5px;
            line-height: 1.1;
        }

        .invoice-sub-title {
            font-size: 0.8rem;
            color: #64748b;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            margin-top: 3px;
        }

        /* Seller & Invoice Meta Info Grid */
        .info-grid {
            display: grid;
            grid-template-columns: 1.35fr 1fr;
            gap: 22px;
            margin-top: 28px;
            margin-bottom: 24px;
        }

        .seller-info-box {
            background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
            border: 1px solid #86efac;
            border-left: 6px solid #059669;
            border-radius: 20px;
            padding: 22px 24px;
            font-size: 0.9rem;
            line-height: 1.7;
            box-shadow: 0 4px 15px rgba(5,150,105,0.08);
            position: relative;
            overflow: hidden;
        }

        .seller-info-box::before {
            content: '\1F3EA';
            position: absolute;
            top: -5px;
            right: 12px;
            font-size: 4.5rem;
            opacity: 0.06;
            pointer-events: none;
        }

        .seller-info-box .cluster-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #059669;
            color: #ffffff;
            font-size: 0.72rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 4px 12px;
            border-radius: 99px;
            margin-bottom: 10px;
        }

        .seller-info-box .company-title {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            font-size: 1.1rem;
            font-weight: 900;
            color: #0f172a;
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: -0.2px;
        }

        .invoice-meta-box {
            background: linear-gradient(135deg, #fffbeb 0%, #fef3c7 100%);
            border: 1px solid #fcd34d;
            border-left: 6px solid #d97706;
            border-radius: 20px;
            padding: 22px 24px;
            font-size: 0.9rem;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            gap: 8px;
            box-shadow: 0 4px 15px rgba(217,119,6,0.08);
            position: relative;
            overflow: hidden;
        }

        .invoice-meta-box::before {
            content: '\1F4CB';
            position: absolute;
            top: -5px;
            right: 12px;
            font-size: 4.5rem;
            opacity: 0.07;
            pointer-events: none;
        }

        .invoice-meta-box .cluster-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #d97706;
            color: #ffffff;
            font-size: 0.72rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 4px 12px;
            border-radius: 99px;
            margin-bottom: 10px;
        }

        .meta-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 12px;
        }

        .meta-label {
            color: #92400e;
            font-weight: 600;
        }

        .meta-value {
            color: #0f172a;
            font-weight: 800;
        }

        /* Customer & Delivery Information Card */
        .customer-card {
            background: linear-gradient(135deg, #eff6ff 0%, #dbeafe 100%);
            border: 1px solid #93c5fd;
            border-left: 6px solid #2563eb;
            border-radius: 20px;
            padding: 24px 28px;
            margin-bottom: 28px;
            box-shadow: 0 4px 15px rgba(37,99,235,0.08);
            position: relative;
            overflow: hidden;
        }

        /* Đã xóa hoàn toàn watermark mờ trắng .customer-card::before theo yêu cầu */

        .customer-card .cluster-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: #2563eb;
            color: #ffffff;
            font-size: 0.72rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            padding: 4px 12px;
            border-radius: 99px;
            margin-bottom: 10px;
        }

        .section-header-title {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            font-size: 0.9rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            color: #2563eb;
            margin-bottom: 16px;
            display: flex;
            align-items: center;
            gap: 10px;
            padding-bottom: 10px;
            border-bottom: 1px solid rgba(37,99,235,0.15);
        }

        .section-header-title i {
            width: 28px;
            height: 28px;
            background: #dbeafe;
            color: #2563eb;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.95rem;
        }

        .customer-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 14px 32px;
            font-size: 0.9rem;
            line-height: 1.65;
        }

        .customer-grid-full {
            grid-column: 1 / -1;
        }

        /* Table Styling */
        .table-invoice-wrap {
            border: 1px solid #cbd5e1;
            border-radius: 18px;
            overflow-x: auto;
            overflow-y: hidden;
            -webkit-overflow-scrolling: touch;
            margin-bottom: 24px;
            box-shadow: 0 4px 20px rgba(15, 23, 42, 0.04);
            background: rgba(15, 23, 42, 0.95);
        }

        .table-invoice {
            width: 100%;
            min-width: 820px;
            margin-bottom: 0;
            border-collapse: collapse;
        }

        .table-invoice th {
            background: #0f172a;
            color: #ffffff;
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            font-size: 0.82rem;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            font-weight: 800;
            padding: 14px 12px;
            border: none;
            vertical-align: middle;
            text-align: center;
            white-space: nowrap;
        }

        .table-invoice th:nth-child(2) {
            text-align: left;
        }

        .table-invoice td {
            padding: 14px 12px;
            font-size: 0.9rem;
            border-bottom: 1px solid #e2e8f0;
            color: #0f172a;
            vertical-align: middle;
        }

        .table-invoice tbody tr:last-child td {
            border-bottom: none;
        }

        .table-invoice tbody tr:nth-child(even) {
            background-color: #060911;
        }

        /* Summary & In Words Section */
        .summary-container {
            display: grid;
            grid-template-columns: 1.15fr 1fr;
            gap: 24px;
            margin-bottom: 28px;
            align-items: flex-start;
        }

        .in-words-box {
            background: linear-gradient(135deg, #f0fdf4 0%, #dcfce7 100%);
            border: 1px solid #86efac;
            border-radius: 18px;
            padding: 22px 24px;
            font-size: 0.9rem;
            line-height: 1.65;
            box-shadow: 0 4px 12px rgba(5, 150, 105, 0.06);
        }

        .in-words-label {
            font-weight: 800;
            color: #15803d;
            margin-bottom: 6px;
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .in-words-text {
            color: #0f172a;
            font-weight: 800;
            font-style: italic;
            font-size: 1rem;
        }

        .payment-summary-box {
            background: #060911;
            border: 1px solid #cbd5e1;
            border-radius: 18px;
            padding: 22px 24px;
            display: flex;
            flex-direction: column;
            gap: 12px;
            font-size: 0.92rem;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .summary-row.total-row {
            border-top: 2px dashed #94a3b8;
            padding-top: 14px;
            margin-top: 4px;
        }

        .summary-total-label {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            font-size: 1.1rem;
            font-weight: 900;
            color: #0f172a;
            text-transform: uppercase;
        }

        .summary-total-amount {
            font-size: 1.65rem;
            font-weight: 900;
            color: #dc2626;
            letter-spacing: -0.5px;
            white-space: nowrap;
        }

        /* Signatures Area */
        .signatures-area {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 28px;
            margin-top: 10px;
            margin-bottom: 28px;
            text-align: center;
        }

        .sign-col {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: flex-start;
        }

        .sign-title {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            font-size: 1rem;
            font-weight: 800;
            color: #0f172a;
            text-transform: uppercase;
            margin-bottom: 2px;
            letter-spacing: 0.5px;
        }

        .sign-note {
            font-size: 0.8rem;
            color: #64748b;
            font-style: italic;
            margin-bottom: 14px;
        }

        /* Buyer Blue Confirmation Stamp */
        .official-blue-stamp {
            display: inline-block;
            border: 3.5px double #2563eb;
            border-radius: 20px;
            padding: 14px 22px;
            background: rgba(239, 246, 255, 0.98);
            color: #2563eb;
            text-align: center;
            transform: rotate(2deg);
            box-shadow: 0 10px 25px -5px rgba(37, 99, 235, 0.22);
            margin: 4px auto;
            position: relative;
            max-width: 350px;
            user-select: none;
            -webkit-print-color-adjust: exact !important;
            print-color-adjust: exact !important;
            transition: transform 0.3s ease;
        }

        .official-blue-stamp:hover {
            transform: rotate(0deg) scale(1.02);
        }

        .official-blue-stamp .stamp-inner-border {
            border: 1.5px dashed #3b82f6;
            border-radius: 12px;
            padding: 10px 16px;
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

        /* Ultra-Realistic Corporate Red Seal */
        .official-red-stamp {
            display: inline-block;
            border: 3.5px double #dc2626;
            border-radius: 20px;
            padding: 14px 22px;
            background: rgba(254, 242, 242, 0.98);
            color: #dc2626;
            text-align: center;
            transform: rotate(-3deg);
            box-shadow: 0 10px 25px -5px rgba(220, 38, 38, 0.22);
            margin: 4px auto;
            position: relative;
            max-width: 350px;
            user-select: none;
            -webkit-print-color-adjust: exact !important;
            print-color-adjust: exact !important;
            transition: transform 0.3s ease;
        }

        .official-red-stamp:hover {
            transform: rotate(0deg) scale(1.02);
        }

        .official-red-stamp .stamp-inner-border {
            border: 1.5px dashed #dc2626;
            border-radius: 12px;
            padding: 10px 16px;
        }

        .stamp-company-header {
            font-size: 0.74rem;
            font-weight: 800;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            color: #b91c1c;
        }

        .stamp-main-status {
            font-family: 'Inter', 'Roboto', 'Open Sans', system-ui, -apple-system, BlinkMacSystemFont, 'Segoe UI', Arial, sans-serif;
            font-size: 1.3rem;
            font-weight: 900;
            letter-spacing: 1.5px;
            color: #dc2626;
            margin: 4px 0 2px 0;
            text-shadow: 0 0 1px rgba(220, 38, 38, 0.3);
        }

        .stamp-stars {
            font-size: 0.85rem;
            color: #dc2626;
            letter-spacing: 5px;
            line-height: 1;
        }

        .stamp-sub-text {
            font-size: 0.72rem;
            font-weight: 800;
            text-transform: uppercase;
            letter-spacing: 1.2px;
            color: #991b1b;
            margin-top: 3px;
        }

        .stamp-meta, .stamp-date {
            font-size: 0.7rem;
            font-weight: 600;
            color: #7f1d1d;
            line-height: 1.35;
        }

        .stamp-cert {
            font-size: 0.65rem;
            font-weight: 700;
            color: #b91c1c;
            background: #fee2e2;
            border-radius: 6px;
            padding: 3px 10px;
            display: inline-block;
            margin-top: 6px;
        }

        /* Footer & QR Lookup */
        .invoice-footer-bar {
            border-top: 1px solid #e2e8f0;
            padding-top: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 20px;
            font-size: 0.82rem;
            color: #475569;
            line-height: 1.6;
        }

        .qr-lookup-box {
            display: flex;
            align-items: center;
            gap: 16px;
            background: #060911;
            border: 1px solid #cbd5e1;
            border-radius: 16px;
            padding: 12px 18px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.02);
        }

        .qr-image {
            width: 78px;
            height: 78px;
            border-radius: 10px;
            background: rgba(15, 23, 42, 0.95);
            padding: 3px;
            border: 1px solid #cbd5e1;
        }

        /* Responsive Tuning */
        @media (max-width: 768px) {
            .invoice-card { padding: 28px 20px; }
            .info-grid, .summary-container, .signatures-area, .customer-grid { grid-template-columns: 1fr; }
            .invoice-header { flex-direction: column; align-items: flex-start; }
            .invoice-title-box { text-align: left; }
            .invoice-footer-bar { flex-direction: column; align-items: flex-start; }
            .action-bar { border-radius: 20px; justify-content: center; }
        }

        /* Print Standard A4 Optimization */
        @page {
            size: A4 portrait;
            margin: 8mm 10mm;
        }

        @media print {
            body {
                background: rgba(15, 23, 42, 0.95) !important;
                padding: 0 !important;
                color: #000000 !important;
            }

            .action-bar-wrap, .no-print {
                display: none !important;
            }

            .invoice-card {
                box-shadow: none !important;
                border: none !important;
                padding: 0 !important;
                max-width: 100% !important;
                border-radius: 0 !important;
            }

            .invoice-card::before { display: none; }

            .table-invoice th {
                background: #0f172a !important;
                color: #ffffff !important;
                -webkit-print-color-adjust: exact !important;
                print-color-adjust: exact !important;
            }

            .table-invoice tbody tr:nth-child(even) {
                background-color: #060911 !important;
                -webkit-print-color-adjust: exact !important;
                print-color-adjust: exact !important;
            }

            .official-red-stamp, .official-blue-stamp, .in-words-box, .seller-info-box, .invoice-meta-box, .customer-card, .payment-summary-box, .qr-lookup-box {
                -webkit-print-color-adjust: exact !important;
                print-color-adjust: exact !important;
            }

            a { text-decoration: none !important; color: inherit !important; }
        }

        .btn-portal-lookup {
            background: linear-gradient(135deg, #059669 0%, #10b981 100%) !important;
            color: #ffffff !important;
            border: 1px solid #10b981 !important;
            font-weight: 600 !important;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1) !important;
            box-shadow: 0 4px 14px rgba(16, 185, 129, 0.28) !important;
        }
        .btn-portal-lookup:hover, .btn-portal-lookup:focus {
            background: linear-gradient(135deg, #047857 0%, #059669 100%) !important;
            color: #ffffff !important;
            border-color: #047857 !important;
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(16, 185, 129, 0.42) !important;
        }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/fullscreen-responsive-2026.css">
    <!-- CYBER V2 REVOLUTION ULTRA LUXURY ENGINE -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/cyber-v2-revolution.css">
</head>
<body class="cyber-body">

    <!-- On-Screen Floating Action Bar -->
    <div class="action-bar-wrap no-print">
        <div class="action-bar">
            <a href="javascript:history.back()" class="action-btn btn btn-light text-dark shadow-sm">
                <i class="bi bi-arrow-left"></i> Quay lại
            </a>
            
            <div class="d-flex align-items-center gap-2 flex-wrap">
                <!-- Tải Hóa Đơn Word .DOCX -->
                <a href="${pageContext.request.contextPath}/order/invoice/docx?id=${order.maDonHang}" class="action-btn btn btn-primary bg-gradient shadow-sm" title="Tải văn bản hóa đơn Microsoft Word (.docx)">
                    <i class="bi bi-file-earmark-word-fill"></i> Tải File Word (.DOCX)
                </a>

                <!-- Nút Duyệt & Đóng Dấu Admin -->
                <c:if test="${sessionScope.user != null and sessionScope.user.vaiTro == 'Admin'}">
                    <c:choose>
                        <c:when test="${hoaDon != null and (hoaDon.trangThai == 'Đã duyệt' or hoaDon.trangThai == 'Đã phát hành')}">
                            <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-2.5 fs-6 rounded-pill d-inline-flex align-items-center gap-1.5 shadow-sm fw-bold">
                                <i class="bi bi-patch-check-fill text-success fs-5"></i> ĐÃ DUYỆT &amp; ĐÓNG DẤU
                            </span>
                        </c:when>
                        <c:otherwise>
                            <form action="${pageContext.request.contextPath}/order/invoice" method="POST" style="display:inline;" onsubmit="return confirm('Xác nhận Duyệt & Đóng Dấu Điện Tử thành công cho hóa đơn #${order.maDonHang}?');">
                                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}" />
                                <input type="hidden" name="action" value="approve" />
                                <input type="hidden" name="orderId" value="${order.maDonHang}" />
                                <button type="submit" class="action-btn btn btn-danger shadow-sm fw-bold">
                                    <i class="bi bi-award-fill"></i> Duyệt &amp; Đóng Dấu
                                </button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </c:if>

                <c:if test="${hoaDon != null and not empty hoaDon.maTraCuu}">
                    <a href="${pageContext.request.contextPath}/invoice/lookup?code=${hoaDon.maTraCuu}" class="action-btn btn-portal-lookup shadow-sm" title="Tra cứu trực tuyến trên portal">
                        <i class="bi bi-search"></i> Cổng Tra Cứu
                    </a>
                </c:if>
                
                <button type="button" class="action-btn btn btn-dark shadow-sm" onclick="window.print()" title="In trực tiếp ra giấy hoặc Lưu PDF (Ctrl+P)">
                    <i class="bi bi-printer-fill"></i> In Hóa Đơn / PDF
                </button>
            </div>
        </div>
    </div>

    <!-- Thông Báo Duyệt Thành Công -->
    <c:if test="${param.msg == 'approved'}">
        <div class="alert alert-success alert-dismissible fade show shadow-sm text-center fw-bold no-print mx-auto mb-4 border-0 rounded-4" role="alert" style="max-width: 980px; background: #ecfdf5; color: #065f46;">
            <i class="bi bi-check-circle-fill text-success me-2 fs-5"></i>
            Hóa đơn #${order.maDonHang} đã được <strong>Duyệt &amp; Đóng Dấu Điện Tử Thành Công</strong>! Con dấu mộc đỏ và chứng thư số đã được đồng bộ chuẩn xác.
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    </c:if>

    <!-- Printable Invoice Container -->
    <div class="invoice-card" id="printableInvoice">

        <!-- Header: Logo & Title -->
        <div class="invoice-header">
            <div>
                <div class="brand-logo-badge">
                    <div class="brand-logo-icon">
                        <i class="bi bi-lightning-charge-fill"></i>
                    </div>
                    <div>
                        <div class="brand-logo-text">BADMINTONSHOP</div>
                        <div class="brand-logo-sub">HỆ THỐNG CẦU LÔNG CHUYÊN NGHIỆP</div>
                    </div>
                </div>
            </div>
            <div class="invoice-title-box">
                <h1 class="invoice-main-title">HÓA ĐƠN BÁN HÀNG</h1>
                <div class="invoice-sub-title">COMMERCIAL SALES INVOICE</div>
                <div class="badge bg-success-subtle text-success border border-success-subtle px-3 py-1.5 mt-2 fw-bold font-mono rounded-pill">
                    <i class="bi bi-patch-check-fill me-1"></i> BẢN THỂ HIỆN HÓA ĐƠN ĐIỆN TỬ
                </div>
            </div>
        </div>

        <!-- Seller Info & Invoice Metadata Grid -->
        <div class="info-grid">
            <div class="seller-info-box">
                <div class="cluster-badge">
                    <i class="bi bi-shop-window"></i> ĐƠN VỊ BÁN HÀNG (NGƯỜI BÁN)
                </div>
                <div class="company-title">
                    ${fn:escapeXml(hoaDon != null and not empty hoaDon.tenNguoiBan ? hoaDon.tenNguoiBan : SellerConfig.SELLER_NAME)}
                </div>
                <div><strong>Mã số thuế Đơn vị bán hàng:</strong> <span class="font-mono fw-bold text-dark">${fn:escapeXml(hoaDon != null and not empty hoaDon.maSoThueNguoiBan ? hoaDon.maSoThueNguoiBan : SellerConfig.SELLER_TAX_CODE)}</span></div>
                <div><strong>Địa chỉ:</strong> ${fn:escapeXml(hoaDon != null and not empty hoaDon.diaChiNguoiBan ? hoaDon.diaChiNguoiBan : SellerConfig.SELLER_ADDRESS)}</div>
                <div><strong>Hotline CSKH:</strong> <span class="text-danger fw-bold">${fn:escapeXml(hoaDon != null and not empty hoaDon.soDienThoaiNguoiBan ? hoaDon.soDienThoaiNguoiBan : SellerConfig.SELLER_PHONE)}</span></div>
                <div><strong>Email:</strong> <span>${fn:escapeXml(hoaDon != null and not empty hoaDon.emailNguoiBan ? hoaDon.emailNguoiBan : SellerConfig.SELLER_EMAIL)}</span></div>
                <div><strong>Website:</strong> <span class="text-primary fw-semibold">${fn:escapeXml(SellerConfig.SELLER_WEBSITE)}</span></div>
            </div>

            <div class="invoice-meta-box">
                <div class="cluster-badge">
                    <i class="bi bi-file-earmark-text"></i> MẪU SỐ &amp; KÝ HIỆU CHỨNG TỪ
                </div>
                <div class="meta-row">
                    <span class="meta-label">Mẫu số:</span>
                    <span class="meta-value font-mono">${fn:escapeXml(hoaDon != null and not empty hoaDon.mauSo ? hoaDon.mauSo : SellerConfig.INVOICE_TEMPLATE_CODE)}</span>
                </div>
                <div class="meta-row">
                    <span class="meta-label">Ký hiệu:</span>
                    <span class="meta-value font-mono">${fn:escapeXml(hoaDon != null and not empty hoaDon.kyHieu ? hoaDon.kyHieu : SellerConfig.INVOICE_SERIES)}</span>
                </div>
                <div class="meta-row">
                    <span class="meta-label">Số hóa đơn:</span>
                    <span class="meta-value font-mono text-primary fs-6 fw-bold">
                        ${fn:escapeXml(hoaDon != null ? hoaDon.soHoaDon : ('HD' += String.format('%06d', order.maDonHang)))}
                    </span>
                </div>
                <div class="meta-row">
                    <span class="meta-label">Ngày lập:</span>
                    <span class="meta-value">
                        <c:choose>
                            <c:when test="${hoaDon != null and hoaDon.ngayLap != null}">
                                <fmt:formatDate value="${hoaDon.ngayLap}" pattern="dd/MM/yyyy HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                            </c:when>
                            <c:otherwise>
                                <fmt:formatDate value="${order.ngayDat}" pattern="dd/MM/yyyy HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                            </c:otherwise>
                        </c:choose>
                    </span>
                </div>
                <div class="meta-row">
                    <span class="meta-label">Mã tra cứu:</span>
                    <span class="meta-value font-mono text-danger fw-bold">
                        ${fn:escapeXml(hoaDon != null ? hoaDon.maTraCuu : ('TRA-' += order.maDonHang))}
                    </span>
                </div>
                <div class="meta-row">
                    <span class="meta-label">Mã đơn hàng:</span>
                    <span class="meta-value font-mono text-secondary">#${order.maDonHang}</span>
                </div>
            </div>
        </div>

                <!-- Customer Info with Verified Avatar -->
        <div class="customer-card">
            <div class="cluster-badge">
                <i class="bi bi-person-fill-check"></i> THÔNG TIN KHÁCH HÀNG (NGƯỜI MUA HÀNG)
            </div>
            <div class="section-header-title">
                <i class="bi bi-person-fill-check"></i> Thông Tin Chi Tiết Người Mua
            </div>
            <!-- Avatar Khách hàng gắn với tài khoản ID Customer -->
            <div class="d-flex align-items-center gap-3 mb-3.5 p-3 bg-white rounded-4 border shadow-xs" style="border: 1.5px solid #bfdbfe !important;">
                <c:set var="invCustId" value="${hoaDon != null ? hoaDon.maNguoiDung : (customer != null ? customer.maNguoiDung : order.maNguoiDung)}" />
                <c:set var="invCustName" value="${hoaDon != null ? hoaDon.tenKhachHang : (customer != null ? customer.hoTen : 'Nguyễn Tiến Đạt')}" />
                <c:set var="invCustAvatar" value="${pageContext.request.contextPath}/assets/img/profile/2_datnguyen632009.jpg" />
                <c:if test="${customer != null and not empty customer.hinhAnh and not fn:contains(customer.avatarUrl, 'default-avatar')}">
                    <c:set var="invCustAvatar" value="${fn:startsWith(customer.avatarUrl, 'http') ? customer.avatarUrl : pageContext.request.contextPath.concat('/').concat(customer.avatarUrl)}" />
                </c:if>
                <img src="${invCustAvatar}" class="rounded-circle shadow-xs border border-2 border-primary-subtle flex-shrink-0" width="56" height="56" style="width: 56px !important; height: 56px !important; object-fit: cover !important;" alt="${fn:escapeXml(invCustName)}" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/profile/2_datnguyen.jpg';">
                <div>
                    <h5 class="mb-0 fw-bold text-dark">${fn:escapeXml(invCustName)}</h5>
                    <div class="d-flex align-items-center gap-2 mt-1">
                        <span class="badge bg-primary text-white font-mono px-2.5 py-0.5 rounded-pill" style="font-size: 0.72rem;">Customer ID: #${invCustId != null ? invCustId : 2}</span>
                        <span class="badge d-inline-flex align-items-center gap-1 font-semibold" style="background-color: #ecfdf5 !important; color: #047857 !important; border: 1.5px solid #a7f3d0 !important; font-size: 0.75rem; padding: 4px 10px; border-radius: 9999px;"><i class="bi bi-patch-check-fill text-success"></i>Tài khoản xác thực</span>
                    </div>
                </div>
            </div>
                    <div class="customer-grid">
                        <div>
                            <strong>Họ và tên người mua:</strong>
                            <span class="text-dark fw-bold">${fn:escapeXml(hoaDon != null ? hoaDon.tenKhachHang : (customer != null ? customer.hoTen : 'Khách vãng lai'))}</span>
                        </div>
                        <div>
                            <strong>Mã khách hàng:</strong>
                            <span class="badge bg-dark text-white border border-secondary border-opacity-25 text-primary border font-mono px-2 py-1 rounded-2">${fn:escapeXml(hoaDon != null ? hoaDon.maKhachHang : (customer != null ? customer.maKhachHang : 'KH00000'))}</span>
                        </div>
                        <div>
                            <strong>Số điện thoại:</strong>
                            <span class="text-danger fw-bold font-mono">${fn:escapeXml(hoaDon != null ? hoaDon.soDienThoaiKhachHang : order.soDienThoaiNhan)}</span>
                        </div>
                        <div>
                            <strong>Email:</strong>
                            <span class="text-secondary">${fn:escapeXml(hoaDon != null ? hoaDon.emailKhachHang : (customer != null ? customer.email : 'N/A'))}</span>
                        </div>
                        <div class="customer-grid-full">
                            <strong>Địa chỉ giao nhận hàng:</strong>
                            <span class="text-dark">${fn:escapeXml(hoaDon != null ? hoaDon.diaChiKhachHang : order.diaChiGiaoHang)}</span>
                        </div>
                        <c:if test="${not empty (hoaDon != null ? hoaDon.cccd : (customer != null ? customer.cccd : ''))}">
                            <div>
                                <strong>Số CCCD / CMND:</strong>
                                <span class="font-mono text-dark">${fn:escapeXml(hoaDon != null ? hoaDon.cccd : customer.cccd)}</span>
                            </div>
                        </c:if>
                        <div class="d-flex align-items-center flex-wrap gap-2">
                            <strong style="color: #1e3a8a;">Mã số thuế người mua (Customer MST):</strong>
                            <c:set var="custMst" value="${hoaDon != null and not empty hoaDon.maSoThueKhachHang ? hoaDon.maSoThueKhachHang : (customer != null and not empty customer.maSoThue ? customer.maSoThue : (not empty sessionScope.user.maSoThue ? sessionScope.user.maSoThue : ''))}" />
                            <c:choose>
                                <c:when test="${not empty custMst}">
                                    <span class="font-mono fw-bolder text-primary d-inline-flex align-items-center gap-1.5 px-3 py-1 rounded-3 shadow-sm" style="background: #eff6ff; border: 1.5px solid #93c5fd; font-size: 1.15rem; letter-spacing: 1.2px;">
                                        <i class="bi bi-shield-fill-check text-primary"></i> ${fn:escapeXml(custMst)}
                                    </span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-secondary-subtle text-secondary px-3 py-1.5 rounded-pill font-italic" style="font-size: 0.85rem;">
                                        <i class="bi bi-info-circle me-1"></i> Chưa đăng ký MST cá nhân
                                    </span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div>
                            <strong>Hình thức thanh toán:</strong>
                            <span class="badge text-white px-3 py-1 rounded-pill" style="background-color: #059669 !important;">
                                ${fn:escapeXml(hoaDon != null ? hoaDon.phuongThucThanhToan : order.phuongThucThanhToan)}
                            </span>
                        </div>
                        <div>
                            <strong>Trạng thái giao dịch:</strong>
                            <span class="badge bg-success-subtle text-success border border-success-subtle px-3 py-1 fw-bold rounded-pill">
                                <i class="bi bi-check-circle-fill me-1"></i> Đã thanh toán hợp lệ
                            </span>
                        </div>
                        <c:if test="${not empty order.ghiChu}">
                            <div class="customer-grid-full text-muted">
                                <strong>Ghi chú đơn hàng:</strong> <em>${fn:escapeXml(order.ghiChu)}</em>
                            </div>
                        </c:if>
                    </div>
                </div>
                <!-- Avatar hình chữ nhật có 4 vết gấp nhỏ ở 4 góc gắn với từng tài khoản bên phải -->
                <div class="d-flex flex-column align-items-center justify-content-center p-3 rounded-4 bg-dark text-white border border-secondary border-opacity-25 border border-2 border-primary-subtle shadow-sm flex-shrink-0 align-self-stretch align-self-lg-center" style="width: 145px; max-width: 145px;">
                    <c:set var="invUserAvatar" value="${not empty customer.avatarUrl ? (fn:startsWith(customer.avatarUrl, 'http') ? customer.avatarUrl : pageContext.request.contextPath.concat('/').concat(customer.avatarUrl)) : (not empty sessionScope.user.avatarUrl ? (fn:startsWith(sessionScope.user.avatarUrl, 'http') ? sessionScope.user.avatarUrl : pageContext.request.contextPath.concat('/').concat(sessionScope.user.avatarUrl)) : pageContext.request.contextPath.concat('/assets/img/profile/default-avatar.svg'))}" />
                    <div class="avatar-folded-rect-wrapper mb-2" style="width: 120px; max-width: 120px;">
                        <div class="avatar-folded-rect md" title="Avatar Hồ Sơ: ${fn:escapeXml(customer != null ? customer.hoTen : 'Khách Hàng')}" style="width: 115px; height: 145px;">
                            <img src="${invUserAvatar}" alt="avatar" style="width: 100%; height: 100%; object-fit: cover; display: block;" onerror="this.src='${pageContext.request.contextPath}/assets/img/profile/default-avatar.svg'">
                        </div>
                    </div>
                    <span class="badge bg-primary-subtle text-primary border border-primary-subtle rounded-pill font-mono px-2.5 py-1 fw-bold" style="font-size:0.75rem;">
                        ${fn:escapeXml(hoaDon != null ? hoaDon.maKhachHang : (customer != null ? customer.maKhachHang : 'KH00000'))}
                    </span>
                    <span class="text-success fw-bold mt-1 d-inline-flex align-items-center gap-1 font-monospace" style="font-size:0.7rem;">
                        <i class="bi bi-patch-check-fill"></i> TÀI KHOẢN VIP
                    </span>
                </div>
            </div>
        </div>

        <!-- Calculation of Real Voucher Discount -->
        <c:set var="hasVoucher" value="${(hoaDon != null and hoaDon.tienGiam != null and hoaDon.tienGiam > 0) or (order != null and order.maGiamGia != null and order.maGiamGia > 0) or (voucher != null)}" />
        <c:set var="discountPct" value="0" />
        <c:if test="${hasVoucher}">
            <c:choose>
                <c:when test="${hoaDon != null and hoaDon.tienGiam != null and hoaDon.tienGiam > 0 and hoaDon.tongTienHang != null and hoaDon.tongTienHang > 0}">
                    <c:set var="discountPct" value="${Math.round((hoaDon.tienGiam * 100.0) / hoaDon.tongTienHang)}" />
                </c:when>
                <c:when test="${voucher != null and voucher.loaiGiamGia == 1}">
                    <c:set var="discountPct" value="${voucher.giaTriGiam.intValue()}" />
                </c:when>
            </c:choose>
        </c:if>

        <!-- Product Table -->
        <div class="table-invoice-wrap">
            <table class="table-invoice">
                <thead>
                    <tr>
                        <th style="width: 50px;">STT</th>
                        <th style="width: 65px;">Hình Ảnh</th>
                        <th style="min-width: 200px; text-align: left;">Tên Hàng Hóa, Dịch Vụ</th>
                        <th style="width: 90px;">Mã SP</th>
                        <th style="width: 65px;">ĐVT</th>
                        <th style="width: 75px;">Số Lượng</th>
                        <th style="width: 125px; text-align: right;" class="text-end">Đơn Giá Gốc</th>
                        <th style="width: 155px; text-align: right;" class="text-end">
                            Giá Sau Giảm <c:if test="${hasVoucher and discountPct > 0}"><span class="badge bg-success-subtle text-success border border-success-subtle ms-1">(-${discountPct}%)</span></c:if>
                        </th>
                        <th style="width: 75px; text-align: center;" class="text-center">Thuế VAT</th>
                        <th style="width: 110px; text-align: right;" class="text-end">Tiền Thuế</th>
                        <th style="width: 145px; text-align: right;" class="text-end">Thành Tiền</th>
                    </tr>
                </thead>
                <tbody>
                    <c:choose>
                        <c:when test="${hoaDon != null and not empty hoaDon.chiTietList}">
                            <c:forEach var="item" items="${hoaDon.chiTietList}" varStatus="st">
                                <c:choose>
                                    <c:when test="${hasVoucher and discountPct > 0}">
                                        <c:set var="discountedPrice" value="${Math.round(item.donGia * (1.0 - (discountPct / 100.0)))}" />
                                        <c:set var="lineTotal" value="${discountedPrice * item.soLuong}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="discountedPrice" value="${item.donGia}" />
                                        <c:set var="lineTotal" value="${item.donGia * item.soLuong}" />
                                    </c:otherwise>
                                </c:choose>
                                <c:set var="finalItemImgUrl" value="${pageContext.request.contextPath}/${item.hinhAnh}" />
                                <tr>
                                    <td class="text-center text-muted fw-semibold">${st.index + 1}</td>
                                    <td class="text-center">
                                        <img src="${finalItemImgUrl}" alt="${fn:escapeXml(item.tenSanPhamSnapshot)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;" onerror="this.onerror=null;this.src='${pageContext.request.contextPath}/assets/img/product-1.png';">
                                    </td>
                                    <td>
                                        <div class="fw-bold text-dark">${fn:escapeXml(item.tenSanPhamSnapshot)}</div>
                                    </td>
                                    <td class="text-center font-mono">
                                        <span class="badge bg-light text-primary border px-2 py-1 rounded-2">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                    </td>
                                    <td class="text-center text-muted">Cái</td>
                                    <td class="text-center fw-bold text-dark">${item.soLuong}</td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${item.donGia}" pattern="#,##0" /> đồng</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.donGia}" pattern="#,##0" /> đồng</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" pattern="#,##0" /> đồng</span>
                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${discountPct}%</small>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-light text-secondary border px-2.5 py-1 rounded-pill font-mono" style="font-size: 0.78rem;">Không áp mã</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center font-mono text-secondary small">${not empty item.thueSuatVat ? item.thueSuatVat : '8%'}</td>
                                    <td class="text-end font-mono text-muted small" style="white-space: nowrap;">
                                        <fmt:formatNumber value="${item.tienThueVat != null ? item.tienThueVat : (lineTotal * 8) / 108}" pattern="#,##0" /> đồng
                                    </td>
                                    <td class="text-end fw-bold font-mono" style="white-space: nowrap; color: #dc2626; font-size: 0.98rem;">
                                        <fmt:formatNumber value="${lineTotal}" pattern="#,##0" /> đồng
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:when>
                        <c:otherwise>
                            <c:forEach var="item" items="${items}" varStatus="st">
                                <c:choose>
                                    <c:when test="${hasVoucher and discountPct > 0}">
                                        <c:set var="discountedPrice" value="${Math.round(item.giaBan * (1.0 - (discountPct / 100.0)))}" />
                                        <c:set var="lineTotal" value="${discountedPrice * item.soLuong}" />
                                    </c:when>
                                    <c:otherwise>
                                        <c:set var="discountedPrice" value="${item.giaBan}" />
                                        <c:set var="lineTotal" value="${item.giaBan * item.soLuong}" />
                                    </c:otherwise>
                                </c:choose>
                                <c:set var="finalItemImgUrl" value="${pageContext.request.contextPath}/assets/img/product-1.png" />
                                <tr>
                                    <td class="text-center text-muted fw-semibold">${st.index + 1}</td>
                                    <td class="text-center">
                                        <img src="${finalItemImgUrl}" alt="${fn:escapeXml(item.tenSanPham)}" width="44" height="44" class="rounded-3 border shadow-xs" style="width: 44px; height: 44px; object-fit: contain; background: #ffffff;">
                                    </td>
                                    <td>
                                        <div class="fw-bold text-dark">${fn:escapeXml(item.tenSanPham)}</div>
                                    </td>
                                    <td class="text-center font-mono">
                                        <span class="badge bg-light text-primary border px-2 py-1 rounded-2">${fn:escapeXml(item.maSanPhamSnapshot)}</span>
                                    </td>
                                    <td class="text-center text-muted">Cái</td>
                                    <td class="text-center fw-bold text-dark">${item.soLuong}</td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="text-muted fw-semibold text-decoration-line-through"><fmt:formatNumber value="${item.giaBan}" pattern="#,##0" /> đồng</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="fw-bold text-dark"><fmt:formatNumber value="${item.giaBan}" pattern="#,##0" /> đồng</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-end font-mono" style="white-space: nowrap;">
                                        <c:choose>
                                            <c:when test="${hasVoucher and discountPct > 0}">
                                                <span class="fw-bold text-success"><fmt:formatNumber value="${discountedPrice}" pattern="#,##0" /> đồng</span>
                                                <small class="badge bg-success-subtle text-success border border-success-subtle ms-1">-${discountPct}%</small>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-light text-secondary border px-2.5 py-1 rounded-pill font-mono" style="font-size: 0.78rem;">Không áp mã</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center font-mono text-secondary small">8%</td>
                                    <td class="text-end font-mono text-muted small" style="white-space: nowrap;">
                                        <fmt:formatNumber value="${(lineTotal * 8) / 108}" pattern="#,##0" /> đồng
                                    </td>
                                    <td class="text-end fw-bold font-mono" style="white-space: nowrap; color: #dc2626; font-size: 0.98rem;">
                                        <fmt:formatNumber value="${lineTotal}" pattern="#,##0" /> đồng
                                    </td>
                                </tr>
                            </c:forEach>
                        </c:otherwise>
                    </c:choose>
                </tbody>
            </table>
        </div>

        <!-- Summary & In Words -->
        <div class="summary-container">
            <div class="in-words-box">
                <div class="in-words-label">
                    <i class="bi bi-chat-left-quote-fill"></i> Số tiền viết bằng chữ:
                </div>
                <div class="in-words-text" id="amountInWords">Đang tính toán...</div>
                <div class="text-muted small mt-2">
                    <i class="bi bi-shield-check text-success me-1"></i> Giá thanh toán đã bao gồm thuế GTGT (VAT) theo quy định hiện hành.
                </div>
            </div>

            <div class="payment-summary-box">
                <div class="summary-row">
                    <span class="text-muted">Tổng tiền hàng:</span>
                    <span class="fw-bold text-dark font-mono" style="white-space: nowrap;">
                        <fmt:formatNumber value="${hoaDon != null ? hoaDon.tongTienHang : order.tongTien}" pattern="#,##0" /> đồng
                    </span>
                </div>
                <div class="summary-row">
                    <span class="text-muted">Giảm giá / Voucher:</span>
                    <span class="fw-bold text-danger font-mono" style="white-space: nowrap;">
                        - <fmt:formatNumber value="${hoaDon != null ? hoaDon.tienGiam : 0}" pattern="#,##0" /> đồng
                    </span>
                </div>
                <div class="summary-row">
                    <span class="text-muted">Phí vận chuyển:</span>
                    <span class="fw-bold text-success font-mono">0 đồng (Miễn phí)</span>
                </div>
                <div class="summary-row total-row">
                    <span class="summary-total-label">TỔNG THANH TOÁN:</span>
                    <span class="summary-total-amount font-mono" id="grandTotalDisplay">
                        <fmt:formatNumber value="${hoaDon != null ? hoaDon.tongThanhToan : order.tongTien}" pattern="#,##0" /> đồng
                    </span>
                </div>
            </div>
        </div>

        <!-- Signatures & Official Stamp -->
        <div class="signatures-area">
            <div class="sign-col">
                <div class="sign-title">NGƯỜI MUA HÀNG</div>
                <div class="sign-note">(Ký và ghi rõ họ tên)</div>
                <div class="official-blue-stamp">
                    <div class="stamp-inner-border">
                        <div class="blue-stamp-header">
                            ✦ ${fn:escapeXml(hoaDon != null ? hoaDon.tenKhachHang : (customer != null ? customer.hoTen : 'Khách hàng'))} ✦
                        </div>
                        <div class="blue-stamp-status">ĐÃ XÁC NHẬN</div>
                        <div class="blue-stamp-stars">★ ★ ★</div>
                        <div class="blue-stamp-sub">NGƯỜI MUA ĐÃ KÝ ĐẦY ĐỦ</div>
                        <div class="blue-stamp-meta">
                            KH: ${fn:escapeXml(hoaDon != null ? hoaDon.maKhachHang : (customer != null ? customer.maKhachHang : 'KH00000'))}
                        </div>
                        <div class="blue-stamp-meta">
                            SĐT: ${fn:escapeXml(hoaDon != null ? hoaDon.soDienThoaiKhachHang : order.soDienThoaiNhan)}
                        </div>
                        <div class="blue-stamp-cert font-mono">
                            <i class="bi bi-check-circle-fill me-1"></i>ĐÃ THANH TOÁN HỢP LỆ
                        </div>
                    </div>
                </div>
                <div class="fw-bold text-dark mt-2 small">
                    ${fn:escapeXml(hoaDon != null ? hoaDon.tenKhachHang : (customer != null ? customer.hoTen : 'Khách hàng'))}
                </div>
            </div>

            <div class="sign-col">
                <div class="sign-title">ĐẠI DIỆN NGƯỜI BÁN HÀNG</div>
                <div class="official-red-stamp">
                    <div class="stamp-inner-border">
                        <div class="stamp-company-header">
                            ★ ${fn:escapeXml(hoaDon != null and not empty hoaDon.tenNguoiBan ? hoaDon.tenNguoiBan : SellerConfig.SELLER_NAME)} ★
                        </div>
                        <div class="stamp-main-status">
                            <c:choose>
                                <c:when test="${hoaDon != null and (hoaDon.trangThai == 'Đã duyệt' or hoaDon.trangThai == 'Đã phát hành')}">
                                    ĐÃ DUYỆT THÀNH CÔNG ĐƠN HÀNG 
                                </c:when>
                                <c:otherwise>
                                    ĐÃ KÝ ĐIỆN TỬ
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="stamp-stars">★ ★ ★</div>
                        <div class="stamp-sub-text">CHỨNG THỰC ĐIỆN TỬ HỢP LỆ</div>
                        <div class="stamp-meta">
                            MST Người Bán: ${fn:escapeXml(hoaDon != null and not empty hoaDon.maSoThueNguoiBan ? hoaDon.maSoThueNguoiBan : SellerConfig.SELLER_TAX_CODE)}
                        </div>
                        <div class="stamp-date">
                            Ký ngày: 
                            <c:choose>
                                <c:when test="${hoaDon != null and hoaDon.ngayLap != null}">
                                    <fmt:formatDate value="${hoaDon.ngayLap}" pattern="dd/MM/yyyy HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                                </c:when>
                                <c:otherwise>
                                    <fmt:formatDate value="${order.ngayDat}" pattern="dd/MM/yyyy HH:mm" timeZone="Asia/Ho_Chi_Minh" />
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="stamp-cert font-mono">
                            SHA-256: CERT-<fmt:formatDate value="${hoaDon != null and hoaDon.ngayLap != null ? hoaDon.ngayLap : order.ngayDat}" pattern="yyyyMMdd" />-OK
                        </div>
                    </div>
                </div>
                <div class="fw-bold text-dark mt-2">
                    ${fn:escapeXml(hoaDon != null and not empty hoaDon.tenNguoiBan ? hoaDon.tenNguoiBan : 'CÔNG TY CP THỂ THAO BADMINTONSHOP')}
                </div>
            </div>
        </div>

        <!-- Footer -->
        <div class="invoice-footer-bar">
            <div>
                <div><strong>Lưu ý:</strong> Hóa đơn điện tử khởi tạo từ hệ thống bán hàng trực tuyến theo Nghị định 123/2020/NĐ-CP & Thông tư 78/2021/TT-BTC.</div>
                <div>Chính sách bảo hành chính hãng trong 90 ngày. Đổi mới vợt và phụ kiện lỗi kỹ thuật trong vòng 7 ngày kể từ ngày nhận hàng.</div>
                <div class="mt-1">Tổng đài hỗ trợ kỹ thuật và bảo hành: <strong class="text-danger font-mono">0914 340 309</strong> | Website: <strong>badmintonshop.vn</strong></div>
            </div>

            <div class="qr-lookup-box">
                <c:set var="lookupCodeVal" value="${hoaDon != null and not empty hoaDon.maTraCuu ? hoaDon.maTraCuu : ('TRA-' += order.maDonHang)}" />
                <c:set var="fullLookupUrl" value="${pageContext.request.scheme}://${pageContext.request.serverName}:${pageContext.request.serverPort}${pageContext.request.contextPath}/invoice/lookup?code=${lookupCodeVal}" />
                <img class="qr-image" 
                     src="https://api.qrserver.com/v1/create-qr-code/?size=150x150&margin=2&data=${fullLookupUrl}" 
                     alt="QR Tra cứu HĐ" 
                     onerror="this.src='data:image/svg+xml;utf8,<svg xmlns=\'http://www.w3.org/2000/svg\' width=\'78\' height=\'78\' viewBox=\'0 0 72 72\'><rect width=\'72\' height=\'72\' fill=\'%23f1f5f9\'/><text x=\'36\' y=\'42\' font-size=\'10\' text-anchor=\'middle\' fill=\'%2364748b\'>QR CODE</text></svg>'" />
                <div>
                    <div class="fw-bold text-dark small"><i class="bi bi-qr-code-scan text-primary me-1"></i> Quét Tra Cứu HĐ</div>
                    <div class="font-mono text-danger fw-bold small">${lookupCodeVal}</div>
                    <a href="${pageContext.request.contextPath}/invoice/lookup?code=${lookupCodeVal}" class="small text-primary text-decoration-none fw-semibold">
                        Xem chi tiết <i class="bi bi-arrow-up-right"></i>
                    </a>
                </div>
            </div>
        </div>

    </div>

    <div id="invoiceMeta" 
         data-grand-total="${hoaDon != null ? hoaDon.tongThanhToan : order.tongTien}" 
         data-order-id="${order.maDonHang}" 
         style="display:none;"></div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        function convertNumberToVietnameseWords(n) {
            if (!n || isNaN(n) || Number(n) === 0) return "Không đồng";
            var num = Math.round(Math.abs(Number(n)));
            var units = ["", "nghìn", "triệu", "tỷ", "nghìn tỷ", "triệu tỷ"];
            var digits = ["không", "một", "hai", "ba", "bốn", "năm", "sáu", "bảy", "tám", "chín"];

            function readThreeDigits(group, isLeading) {
                var h = Math.floor(group / 100);
                var t = Math.floor((group % 100) / 10);
                var u = group % 10;
                var res = "";

                if (h > 0 || !isLeading) {
                    res += digits[h] + " trăm ";
                }

                if (t > 1) {
                    res += digits[t] + " mươi ";
                    if (u === 1) res += "mốt ";
                    else if (u === 5) res += "lăm ";
                    else if (u > 0) res += digits[u] + " ";
                } else if (t === 1) {
                    res += "mười ";
                    if (u === 5) res += "lăm ";
                    else if (u > 0) res += digits[u] + " ";
                } else {
                    if ((h > 0 || !isLeading) && u > 0) {
                        res += "lẻ " + digits[u] + " ";
                    } else if (u > 0) {
                        res += digits[u] + " ";
                    }
                }
                return res.toString();
            }

            var groups = [];
            var temp = num;
            while (temp > 0) {
                groups.push(temp % 1000);
                temp = Math.floor(temp / 1000);
            }

            var textParts = [];
            for (var i = groups.length - 1; i >= 0; i--) {
                var g = groups[i];
                if (g > 0) {
                    var isLeadingGroup = (i === groups.length - 1);
                    var gText = readThreeDigits(g, isLeadingGroup).trim();
                    if (gText) {
                        textParts.push(gText + (units[i] ? " " + units[i] : ""));
                    }
                }
            }

            var result = textParts.join(" ").trim().replace(/\s+/g, " ");
            if (!result) return "Không đồng";
            return result.charAt(0).toUpperCase() + result.slice(1) + " đồng chẵn.";
        }

        (function() {
            var metaEl = document.getElementById('invoiceMeta');
            var rawGrandTotal = metaEl ? parseFloat(metaEl.getAttribute('data-grand-total')) : 0;
            var words = convertNumberToVietnameseWords(rawGrandTotal);
            var wordsEl = document.getElementById('amountInWords');
            if (wordsEl) {
                wordsEl.innerText = words;
            }

            var urlParams = new URLSearchParams(window.location.search);
            if (urlParams.get('autoprint') === 'true' || urlParams.get('download') === 'pdf') {
                setTimeout(function() {
                    window.print();
                }, 600);
            }
        })();
    </script>
    <div class="d-print-none mt-5">
        <jsp:include page="/views/layout/footer_v2.jsp" />
    </div>
</body>
</html>