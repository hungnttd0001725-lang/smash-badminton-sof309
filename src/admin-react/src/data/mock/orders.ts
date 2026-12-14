import type { Order } from '../../types/order';

// [MOCK DATA] — Not production data. Canonical order statuses from BadmintonShop backend.
export const mockOrders: Order[] = [
  {
    id: 1, code: 'DH00001', customerId: 2, customerName: 'Nguyễn Tiến Đạt', customerEmail: 'datnguyen632009@gmail.com', customerPhone: '0914340309',
    shippingAddress: '123 Trần Phú, Hải Châu, Đà Nẵng',
    items: [{ id: 1, productId: 1, productName: 'Vợt Yonex Astrox 88D Pro', imageUrl: 'https://placehold.co/40x40/059669/white?text=V', unitPrice: 4200000, quantity: 1, subtotal: 4200000 }],
    subtotal: 4200000, discount: 200000, shippingFee: 30000, total: 4030000,
    couponCode: 'WELCOME10', status: 'Hoàn thành', paymentMethod: 'Chuyển khoản', paymentStatus: 'Đã thanh toán',
    note: '', createdAt: '2026-09-20T09:00:00Z', updatedAt: '2026-09-22T15:30:00Z',
  },
  {
    id: 2, code: 'DH00002', customerId: 3, customerName: 'Trần Thị Mai', customerEmail: 'mai.tran@gmail.com', customerPhone: '0901234567',
    shippingAddress: '456 Lê Lợi, Bình Thạnh, TP.HCM',
    items: [
      { id: 2, productId: 3, productName: 'Cầu lông Yonex AS-50', imageUrl: 'https://placehold.co/40x40/10b981/white?text=C', unitPrice: 650000, quantity: 2, subtotal: 1300000 },
      { id: 3, productId: 7, productName: 'Grip Yonex AC108EX', imageUrl: 'https://placehold.co/40x40/059669/white?text=G', unitPrice: 85000, quantity: 3, subtotal: 255000 },
    ],
    subtotal: 1555000, discount: 0, shippingFee: 25000, total: 1580000,
    couponCode: null, status: 'Đang giao hàng', paymentMethod: 'COD', paymentStatus: 'Chưa thanh toán',
    note: 'Giao buổi sáng', createdAt: '2026-09-25T11:00:00Z', updatedAt: '2026-09-26T08:00:00Z',
  },
  {
    id: 3, code: 'DH00003', customerId: 4, customerName: 'Lê Văn Hùng', customerEmail: 'hung.le@gmail.com', customerPhone: '0987654321',
    shippingAddress: '789 Hùng Vương, Hồng Bàng, Hải Phòng',
    items: [{ id: 4, productId: 10, productName: 'Vợt Lining N90 III', imageUrl: 'https://placehold.co/40x40/059669/white?text=V', unitPrice: 5500000, quantity: 1, subtotal: 5500000 }],
    subtotal: 5500000, discount: 500000, shippingFee: 0, total: 5000000,
    couponCode: 'VIP20', status: 'Đang xử lý', paymentMethod: 'Chuyển khoản', paymentStatus: 'Chờ xác nhận',
    note: '', createdAt: '2026-09-27T14:00:00Z', updatedAt: '2026-09-27T14:01:00Z',
  },
  {
    id: 4, code: 'DH00004', customerId: 5, customerName: 'Phạm Thị Hoa', customerEmail: 'hoa.pham@gmail.com', customerPhone: '0912345678',
    shippingAddress: '321 Nguyễn Trãi, Thanh Xuân, Hà Nội',
    items: [{ id: 5, productId: 4, productName: 'Giày Victor A970 ACE', imageUrl: 'https://placehold.co/40x40/6ee7b7/slate?text=G', unitPrice: 2100000, quantity: 1, subtotal: 2100000 }],
    subtotal: 2100000, discount: 0, shippingFee: 30000, total: 2130000,
    couponCode: null, status: 'Chờ xác nhận', paymentMethod: 'COD', paymentStatus: 'Chưa thanh toán',
    note: '', createdAt: '2026-09-28T09:30:00Z', updatedAt: '2026-09-28T09:30:00Z',
  },
  {
    id: 5, code: 'DH00005', customerId: 2, customerName: 'Nguyễn Tiến Đạt', customerEmail: 'datnguyen632009@gmail.com', customerPhone: '0914340309',
    shippingAddress: '123 Trần Phú, Hải Châu, Đà Nẵng',
    items: [{ id: 6, productId: 5, productName: 'Túi vợt Yonex BA82226', imageUrl: 'https://placehold.co/40x40/34d399/white?text=T', unitPrice: 1350000, quantity: 1, subtotal: 1350000 }],
    subtotal: 1350000, discount: 0, shippingFee: 25000, total: 1375000,
    couponCode: null, status: 'Đã hủy', paymentMethod: 'COD', paymentStatus: 'Chưa thanh toán',
    note: 'Khách yêu cầu hủy', createdAt: '2026-09-15T10:00:00Z', updatedAt: '2026-09-16T08:00:00Z',
  },
];
