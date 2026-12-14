/**
 * ==============================================================================
 * SMASH BADMINTON - LẬP TRÌNH CƠ SỞ VỚI JAVASCRIPT: ADMIN ORDER OPS
 * File: admin-order-ops.js
 * Quản trị quy trình xử lý đơn hàng, in vận đơn nhiệt, cập nhật trạng thái
 * thời gian thực và thống kê danh sách (WEB1044 Bài 2, 5, 6, 8).
 * ==============================================================================
 */

class AdminOrderOps {
    constructor() {
        this.statusWorkflow = ['CHO_XAC_NHAN', 'DA_XAC_NHAN', 'DANG_GIAO', 'DA_GIAO', 'DA_HUY'];
        this.init();
    }

    init() {
        if (typeof document === 'undefined') return;
        this.bindStatusUpdateButtons();
        this.bindPrintSlipButtons();
    }

    filterOrdersByStatus(orders = [], targetStatus = 'DA_XAC_NHAN') {
        if (!Array.isArray(orders)) return [];
        return orders.filter(o => o.status === targetStatus);
    }

    filterOrdersByCustomer(orders = [], keyword = '') {
        if (!Array.isArray(orders) || !keyword) return orders || [];
        const clean = keyword.toLowerCase().trim();
        return orders.filter(o => {
            const name = (o.customerName || o.customer?.fullName || '').toLowerCase();
            const phone = (o.phone || o.customer?.phone || '').toLowerCase();
            return name.includes(clean) || phone.includes(clean);
        });
    }

    async updateStatus(orderId, newStatus) {
        if (!orderId || !newStatus) return false;

        try {
            const contextPath = typeof window !== 'undefined' && window.location.pathname.startsWith('/badmintonshop.vn') ? '/badmintonshop.vn' : '';
            const response = await fetch(`${contextPath}/admin/orders`, {
                method: 'POST',
                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                body: new URLSearchParams({
                    action: 'updateStatus',
                    orderId: String(orderId),
                    status: newStatus
                })
            });

            if (response.ok) {
                if (window.BadmintonToast) {
                    window.BadmintonToast.success(`Đơn hàng #${orderId} đã chuyển sang trạng thái: ${newStatus}`, 'CẬP NHẬT ĐƠN HÀNG');
                }
                this.updateRowStatusDOM(orderId, newStatus);
                return true;
            } else {
                throw new Error(`HTTP ${response.status}`);
            }
        } catch (err) {
            if (window.ErrorHandler) {
                window.ErrorHandler.handle(err, 'AdminOrderOps');
            }
            return false;
        }
    }

    updateRowStatusDOM(orderId, newStatus) {
        const row = document.querySelector(`[data-order-id="${orderId}"]`)?.closest('tr');
        if (row) {
            const badge = row.querySelector('.order-status-badge, .badge');
            if (badge) {
                badge.textContent = newStatus;
                badge.className = `badge ${newStatus === 'DA_HUY' ? 'bg-danger' : newStatus === 'DA_GIAO' ? 'bg-success' : 'bg-primary'}`;
            }
        }
    }

    printPackingSlip(orderData) {
        if (!orderData) return;
        const printWindow = window.open('', '_blank', 'width=800,height=600');
        if (!printWindow) {
            if (window.BadmintonToast) {
                window.BadmintonToast.warning('Trình duyệt đã chặn cửa sổ in phiếu. Vui lòng cho phép popup để in!', 'IN PHIẾU');
            }
            return;
        }

        printWindow.document.write(`
            <!DOCTYPE html>
            <html>
            <head>
                <title>Phiếu Giao Hàng - #${orderData.id || 'ORDER'}</title>
                <style>
                    body { font-family: system-ui, -apple-system, sans-serif; padding: 24px; color: #1e293b; }
                    .header { text-align: center; border-bottom: 2px dashed #94a3b8; padding-bottom: 12px; margin-bottom: 16px; }
                    .title { font-size: 1.4rem; font-weight: bold; margin: 0; }
                    .meta-row { display: flex; justify-content: space-between; margin-bottom: 8px; font-size: 0.95rem; }
                    .table { width: 100%; border-collapse: collapse; margin-top: 16px; }
                    .table th, .table td { border: 1px solid #cbd5e1; padding: 8px 12px; text-align: left; }
                    .total { text-align: right; font-size: 1.2rem; font-weight: bold; margin-top: 16px; }
                </style>
            </head>
            <body>
                <div class="header">
                    <h2 class="title">🏸 SMASH BADMINTON SHOP 2026</h2>
                    <p style="margin: 4px 0;">PHIẾU XUẤT KHO & GIAO HÀNG HỎA TỐC</p>
                </div>
                <div class="meta-row"><span>Mã đơn hàng: <strong>#${orderData.id || ''}</strong></span><span>Ngày: <strong>${new Date().toLocaleDateString('vi-VN')}</strong></span></div>
                <div class="meta-row"><span>Khách hàng: <strong>${orderData.customerName || 'Khách vãng lai'}</strong></span><span>SĐT: <strong>${orderData.phone || ''}</strong></span></div>
                <p>Địa chỉ giao hàng: <strong>${orderData.address || 'Tại cửa hàng'}</strong></p>
                <div class="total">Tổng thanh toán: ${new Intl.NumberFormat('vi-VN').format(orderData.total || 0)}đ</div>
                <script>window.onload = function() { window.print(); };</script>
            </body>
            </html>
        `);
        printWindow.document.close();
    }

    bindStatusUpdateButtons() {
        document.addEventListener('click', (e) => {
            const btn = e.target.closest('[data-order-action]');
            if (!btn) return;

            e.preventDefault();
            const action = btn.getAttribute('data-order-action');
            const orderId = btn.getAttribute('data-order-id');

            if (action && orderId) {
                this.updateStatus(orderId, action);
            }
        });
    }

    bindPrintSlipButtons() {
        document.addEventListener('click', (e) => {
            const btn = e.target.closest('[data-action="print-order-slip"]');
            if (!btn) return;

            e.preventDefault();
            const orderData = {
                id: btn.getAttribute('data-order-id') || '1001',
                customerName: btn.getAttribute('data-customer') || 'Nguyễn Tiến Đạt',
                phone: btn.getAttribute('data-phone') || '0914340309',
                address: btn.getAttribute('data-address') || 'Đà Nẵng',
                total: Number(btn.getAttribute('data-total')) || 2070000
            };
            this.printPackingSlip(orderData);
        });
    }
}

if (typeof window !== 'undefined') {
    window.AdminOrderOps = AdminOrderOps;
    document.addEventListener('DOMContentLoaded', () => {
        window.SmashAdminOrderOps = new AdminOrderOps();
    });
}

if (typeof module !== 'undefined' && module.exports) {
    AdminOrderOps.AdminOrderOps = AdminOrderOps;
    AdminOrderOps.default = AdminOrderOps;
    module.exports = AdminOrderOps;
}
