// ─── Customer Types ───────────────────────────────────────────────────────────
export type CustomerStatus = 'Active' | 'Inactive' | 'Banned';
export type CustomerRole = 'Customer' | 'Staff' | 'Admin' | 'Technician' | 'Warehouse';

export interface Customer {
  id: number;
  code: string; // KH00001 format
  fullName: string;
  email: string;
  phone: string;
  address: string;
  role: CustomerRole;
  status: CustomerStatus;
  loyaltyPoints: number;
  totalOrders: number;
  totalSpent: number;
  lastOrderAt: string | null;
  createdAt: string;
}

// ─── Analytics Types ──────────────────────────────────────────────────────────
export interface RevenueDataPoint {
  date: string;
  revenue: number;
  orders: number;
}

export interface CategorySales {
  category: string;
  revenue: number;
  percentage: number;
}

export interface TopProduct {
  id: number;
  name: string;
  sales: number;
  revenue: number;
  imageUrl: string;
}

export interface AnalyticsSummary {
  totalRevenue: number;
  totalOrders: number;
  totalCustomers: number;
  totalProducts: number;
  revenueGrowth: number;
  ordersGrowth: number;
  customersGrowth: number;
  productsGrowth: number;
}

// ─── Message Types ────────────────────────────────────────────────────────────
export type MessageStatus = 'unread' | 'read';

export interface Message {
  id: number;
  from: string;
  email: string;
  subject: string;
  body: string;
  status: MessageStatus;
  createdAt: string;
}

// ─── Notification Types ───────────────────────────────────────────────────────
export interface Notification {
  id: number;
  title: string;
  body: string;
  type: 'order' | 'payment' | 'stock' | 'system';
  read: boolean;
  createdAt: string;
}
