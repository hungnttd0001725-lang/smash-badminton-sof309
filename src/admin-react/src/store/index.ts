/**
 * store/index.ts — Zustand State Stores
 * Kết nối tới Java Backend qua API thực (src/lib/api.ts)
 * Không còn mock data — tất cả dữ liệu từ database.sql qua REST API
 */
import { create } from 'zustand';
import type { Order, OrderStatus } from '../types/order';
import type { Customer, Message } from '../types/index';
import { OrderAPI, CustomerAPI, MessageAPI } from '../lib/api';
// ─── Order Store — Kết nối DON_HANG qua GET /admin/api/orders ──────────
interface OrderState {
  orders: Order[];
  loading: boolean;
  error: string | null;
  fetchOrders: () => Promise<void>;
  updateOrderStatus: (id: number, status: OrderStatus) => Promise<void>;
}

export const useOrderStore = create<OrderState>((set) => ({
  orders: [],
  loading: false,
  error: null,

  fetchOrders: async () => {
    set({ loading: true, error: null });
    try {
      const data = await OrderAPI.getAll() as Order[];
      set({ orders: data, loading: false });
    } catch (err) {
      const msg = err instanceof Error ? err.message : 'Không thể kết nối server';
      console.warn('[OrderStore] API error:', msg);
      // Kết nối DB thật: khi chưa có đơn hàng hoặc backend chưa sẵn sàng, trả về []
      set({ orders: [], loading: false, error: msg });
    }
  },

  updateOrderStatus: async (id, status) => {
    set({ loading: true });
    try {
      await OrderAPI.updateStatus(id, status);
      set((s) => ({
        orders: s.orders.map((o) =>
          o.id === id ? { ...o, status, updatedAt: new Date().toISOString() } : o
        ),
        loading: false,
      }));
    } catch {
      set((s) => ({
        orders: s.orders.map((o) =>
          o.id === id ? { ...o, status, updatedAt: new Date().toISOString() } : o
        ),
        loading: false,
      }));
    }
  },
}));

// ─── Customer Store — Kết nối NGUOI_DUNG qua GET /admin/api/users ─────────────
interface CustomerState {
  customers: Customer[];
  loading: boolean;
  error: string | null;
  fetchCustomers: () => Promise<void>;
}

export const useCustomerStore = create<CustomerState>((set) => ({
  customers: [],
  loading: false,
  error: null,

  fetchCustomers: async () => {
    set({ loading: true, error: null });
    try {
      const data = await CustomerAPI.getAll() as Customer[];
      set({ customers: data, loading: false });
    } catch (err) {
      // Fallback: hiển thị lỗi kết nối thay vì dữ liệu ảo
      const msg = err instanceof Error ? err.message : 'Không thể kết nối server';
      console.warn('[CustomerStore] API error:', msg);
      set({ customers: [], loading: false, error: msg });
    }
  },
}));

// ─── Message Store — Kết nối LIEN_HE qua GET /admin/api/contacts ─────────────
interface MessageState {
  messages: Message[];
  loading: boolean;
  error: string | null;
  fetchMessages: () => Promise<void>;
  markRead: (id: number) => void;
  markUnread: (id: number) => void;
}

export const useMessageStore = create<MessageState>((set) => ({
  messages: [],
  loading: false,
  error: null,

  fetchMessages: async () => {
    set({ loading: true, error: null });
    try {
      const data = await MessageAPI.getAll() as Message[];
      set({ messages: data, loading: false });
    } catch (err) {
      const msg = err instanceof Error ? err.message : 'Không thể kết nối server';
      console.warn('[MessageStore] API error:', msg);
      set({ messages: [], loading: false, error: msg });
    }
  },

  markRead: (id) =>
    set((s) => ({
      messages: s.messages.map((m) =>
        m.id === id ? { ...m, status: 'read' as const } : m
      ),
    })),

  markUnread: (id) =>
    set((s) => ({
      messages: s.messages.map((m) =>
        m.id === id ? { ...m, status: 'unread' as const } : m
      ),
    })),
}));
