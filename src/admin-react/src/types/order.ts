// ─── Order Types ──────────────────────────────────────────────────────────────
// Canonical order statuses matching BadmintonShop backend
export type OrderStatus =
  | 'Chờ xác nhận'
  | 'Đang xử lý'
  | 'Đang giao hàng'
  | 'Hoàn thành'
  | 'Đã hủy';

export type PaymentMethod = 'COD' | 'Chuyển khoản' | 'Tiền mặt';
export type PaymentStatus = 'Chưa thanh toán' | 'Đã thanh toán' | 'Chờ xác nhận';

export interface OrderItem {
  id: number;
  productId: number;
  productName: string;
  imageUrl: string;
  unitPrice: number;
  quantity: number;
  subtotal: number;
}

export interface Order {
  id: number;
  code: string;
  customerId: number;
  customerName: string;
  customerEmail: string;
  customerPhone: string;
  shippingAddress: string;
  items: OrderItem[];
  subtotal: number;
  discount: number;
  shippingFee: number;
  total: number;
  couponCode: string | null;
  status: OrderStatus;
  paymentMethod: PaymentMethod;
  paymentStatus: PaymentStatus;
  note: string;
  createdAt: string;
  updatedAt: string;
}

export const ORDER_STATUSES: OrderStatus[] = [
  'Chờ xác nhận',
  'Đang xử lý',
  'Đang giao hàng',
  'Hoàn thành',
  'Đã hủy',
];
