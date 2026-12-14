export type ProductStatus = 'in_stock' | 'low_stock' | 'out_of_stock';

export interface Product {
  id: string;
  name: string;
  sku: string;
  categoryId: string;
  categoryName: string;
  price: number;
  originalPrice?: number;
  costPrice?: number;
  stock: number;
  status: ProductStatus;
  image: string;
  brand: string;
  rating?: number;
  salesCount: number;
  createdAt: string;
  description?: string;
  featured?: boolean;
  tags?: string[];
}

export interface Category {
  id: string;
  name: string;
  slug: string;
  description: string;
  iconName: string;
  productCount: number;
  status: 'active' | 'inactive';
  createdAt: string;
}

export interface OrderItem {
  productId: string;
  productName: string;
  productImage?: string;
  image?: string;
  sku?: string;
  quantity: number;
  price: number;
}

export type OrderStatus = 'completed' | 'processing' | 'shipped' | 'cancelled' | 'pending' | 'confirmed' | 'shipping';
export type PaymentStatus = 'paid' | 'pending' | 'failed' | 'refunded' | 'unpaid';

export interface Order {
  id: string;
  orderNumber?: string;
  customerName: string;
  customerEmail?: string;
  email?: string;
  customerPhone?: string;
  phone?: string;
  customerAvatar?: string;
  items: OrderItem[];
  totalAmount: number;
  paymentStatus: PaymentStatus;
  orderStatus?: OrderStatus;
  status?: OrderStatus;
  paymentMethod: string;
  createdAt: string;
  shippingAddress: string;
  notes?: string;
}

export interface StringingTicket {
  id: string;
  customerName: string;
  phone: string;
  racketName: string;
  stringType: string;
  tension: string;
  pattern: string;
  technician: string;
  price: number;
  status: 'PENDING' | 'DANG_DAN' | 'HOAN_THANH' | 'DA_TRA_KHACH';
  createdAt: string;
  dueDate?: string;
  notes?: string;
}

export type CustomerTier = 'standard' | 'vip' | 'platinum';

export interface Customer {
  id: string;
  name: string;
  email: string;
  phone: string;
  avatar: string;
  totalSpent: number;
  ordersCount: number;
  status: 'active' | 'inactive';
  tier: CustomerTier;
  lastOrderDate: string;
  joinedDate: string;
  city: string;
  address: string;
}

export interface MetricCardData {
  title: string;
  value: string;
  rawValue: number;
  change: number; // percentage
  trend: 'up' | 'down';
  timeframe: string;
  icon: string;
}

export interface RevenueDataPoint {
  date: string;
  revenue: number;
  orders: number;
  profit: number;
}

export interface CategorySalesData {
  name: string;
  value: number;
  color: string;
  count: number;
}

export interface CustomerGrowthData {
  month: string;
  newCustomers: number;
  returningCustomers: number;
}

export interface ChatMessage {
  id: string;
  senderId: string;
  text: string;
  timestamp: string;
  isMe: boolean;
}

export interface Conversation {
  id: string;
  participantId: string;
  name: string;
  avatar: string;
  role: string;
  lastMessage: string;
  lastMessageTime: string;
  unreadCount: number;
  isOnline: boolean;
  messages: ChatMessage[];
}

export interface ToastNotification {
  id: string;
  title: string;
  message?: string;
  type: 'success' | 'error' | 'info' | 'warning';
  duration?: number;
}

export interface UserSettings {
  general: {
    storeName: string;
    storeEmail: string;
    phone: string;
    currency: string;
    timezone: string;
  };
  profile: {
    fullName: string;
    title: string;
    email: string;
    avatar: string;
    bio: string;
  };
  security: {
    twoFactorAuth: boolean;
    sessionTimeout: number; // minutes
    passwordLastChanged: string;
  };
  notifications: {
    emailOrders: boolean;
    emailInventory: boolean;
    smsAlerts: boolean;
    pushDesktop: boolean;
    weeklyReport: boolean;
  };
  appearance: {
    theme: 'light' | 'dark' | 'system';
    compactSidebar: boolean;
    tableDense: boolean;
    accentColor: string;
  };
}
