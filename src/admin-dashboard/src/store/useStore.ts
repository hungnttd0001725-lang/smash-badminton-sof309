import { create } from 'zustand';
import {
  Product,
  Category,
  Order,
  OrderItem,
  Customer,
  Conversation,
  UserSettings,
  ToastNotification,
  OrderStatus,
  PaymentStatus,
  StringingTicket,
} from '@/types';
import {
  initialProducts,
  initialCategories,
  initialOrders,
  initialCustomers,
  initialConversations,
  initialSettings,
  initialStringingTickets,
} from '@/data/mockData';

export type {
  Product,
  Category,
  Order,
  OrderItem,
  Customer,
  Conversation,
  UserSettings,
  ToastNotification,
  OrderStatus,
  PaymentStatus,
  StringingTicket,
};

interface AdminStore {
  // Theme & Layout
  theme: 'light' | 'dark';
  setTheme: (theme: 'light' | 'dark') => void;
  toggleTheme: () => void;
  isSidebarCollapsed: boolean;
  setSidebarCollapsed: (collapsed: boolean) => void;
  toggleSidebar: () => void;
  isMobileSidebarOpen: boolean;
  setMobileSidebarOpen: (open: boolean) => void;

  // Products CRUD
  products: Product[];
  addProduct: (product: any) => void;
  updateProduct: (id: string, product: Partial<Product>) => void;
  deleteProduct: (id: string) => void;

  // Categories CRUD
  categories: Category[];
  addCategory: (category: Omit<Category, 'id' | 'createdAt' | 'productCount'>) => void;
  updateCategory: (id: string, category: Partial<Category>) => void;
  deleteCategory: (id: string) => void;

  // Orders
  orders: Order[];
  updateOrderStatus: (id: string, status: OrderStatus | any) => void;
  updatePaymentStatus: (id: string, status: PaymentStatus | any) => void;

  // Stringing Tickets
  stringingTickets: StringingTicket[];
  updateStringingStatus: (id: string, status: StringingTicket['status']) => void;
  assignStringingTechnician: (id: string, technician: string) => void;

  // Customers
  customers: Customer[];
  updateCustomer: (id: string, customer: Partial<Customer>) => void;

  // Messages
  conversations: Conversation[];
  activeConversationId: string;
  setActiveConversationId: (id: string) => void;
  sendMessage: (conversationId: string, text: string) => void;

  // Settings
  settings: UserSettings;
  updateSettings: <K extends keyof UserSettings>(section: K, values: Partial<UserSettings[K]>) => void;

  // Toasts
  toasts: ToastNotification[];
  addToast: (title: string, message?: string, type?: 'success' | 'error' | 'info' | 'warning', duration?: number) => void;
  removeToast: (id: string) => void;
}

export const useStore = create<AdminStore>((set, get) => {
  // Initialize theme from storage or system
  const savedTheme = (typeof window !== 'undefined' && (localStorage.getItem('saas_theme') as 'light' | 'dark')) || 'light';
  if (typeof document !== 'undefined') {
    if (savedTheme === 'dark') {
      document.documentElement.classList.add('dark');
    } else {
      document.documentElement.classList.remove('dark');
    }
  }

  return {
    theme: savedTheme,
    setTheme: (theme) => {
      localStorage.setItem('saas_theme', theme);
      if (theme === 'dark') {
        document.documentElement.classList.add('dark');
      } else {
        document.documentElement.classList.remove('dark');
      }
      set({ theme });
    },
    toggleTheme: () => {
      const nextTheme = get().theme === 'light' ? 'dark' : 'light';
      get().setTheme(nextTheme);
    },

    isSidebarCollapsed: false,
    setSidebarCollapsed: (collapsed) => set({ isSidebarCollapsed: collapsed }),
    toggleSidebar: () => set((state) => ({ isSidebarCollapsed: !state.isSidebarCollapsed })),
    isMobileSidebarOpen: false,
    setMobileSidebarOpen: (open) => set({ isMobileSidebarOpen: open }),

    // Products
    products: initialProducts,
    addProduct: (productData) => {
      const newProduct: Product = {
        ...productData,
        id: `prod-${Date.now()}`,
        salesCount: 0,
        rating: 5.0,
        createdAt: new Date().toISOString().split('T')[0],
      };
      set((state) => ({ products: [newProduct, ...state.products] }));
      get().addToast('Đã thêm sản phẩm!', `Sản phẩm ${newProduct.name} đã được lưu thành công.`, 'success');
    },
    updateProduct: (id, productData) => {
      set((state) => ({
        products: state.products.map((p) => (p.id === id ? { ...p, ...productData } : p)),
      }));
      get().addToast('Cập nhật thành công!', 'Thông tin sản phẩm đã được thay đổi.', 'success');
    },
    deleteProduct: (id) => {
      const p = get().products.find((prod) => prod.id === id);
      set((state) => ({
        products: state.products.filter((prod) => prod.id !== id),
      }));
      get().addToast('Đã xóa sản phẩm', p ? `Đã xóa ${p.name} khỏi danh sách.` : 'Đã xóa sản phẩm thành công.', 'info');
    },

    // Categories
    categories: initialCategories,
    addCategory: (catData) => {
      const newCat: Category = {
        ...catData,
        id: `cat-${Date.now()}`,
        productCount: 0,
        createdAt: new Date().toISOString().split('T')[0],
      };
      set((state) => ({ categories: [...state.categories, newCat] }));
      get().addToast('Đã thêm danh mục!', `Danh mục ${newCat.name} đã được tạo.`, 'success');
    },
    updateCategory: (id, catData) => {
      set((state) => ({
        categories: state.categories.map((c) => (c.id === id ? { ...c, ...catData } : c)),
      }));
      get().addToast('Đã cập nhật danh mục!', 'Thay đổi danh mục thành công.', 'success');
    },
    deleteCategory: (id) => {
      set((state) => ({
        categories: state.categories.filter((c) => c.id !== id),
      }));
      get().addToast('Đã xóa danh mục', 'Danh mục đã được xóa.', 'info');
    },

    // Orders
    orders: initialOrders,
    updateOrderStatus: (id, orderStatus) => {
      set((state) => ({
        orders: state.orders.map((o) => (o.id === id ? { ...o, orderStatus, status: orderStatus } : o)),
      }));
      get().addToast('Cập nhật trạng thái đơn!', `Đơn hàng #${id} chuyển sang: ${orderStatus}`, 'info');
    },
    updatePaymentStatus: (id, paymentStatus) => {
      set((state) => ({
        orders: state.orders.map((o) => (o.id === id ? { ...o, paymentStatus } : o)),
      }));
      get().addToast('Cập nhật thanh toán!', `Trạng thái thanh toán: ${paymentStatus}`, 'info');
    },

    // Stringing Tickets
    stringingTickets: initialStringingTickets,
    updateStringingStatus: (id, status) => {
      set((state) => ({
        stringingTickets: state.stringingTickets.map((t) => (t.id === id ? { ...t, status } : t)),
      }));
      get().addToast('Cập nhật tiến độ đan', `Phiếu #${id} chuyển sang: ${status}`, 'info');
    },
    assignStringingTechnician: (id, technician) => {
      set((state) => ({
        stringingTickets: state.stringingTickets.map((t) => (t.id === id ? { ...t, technician } : t)),
      }));
      get().addToast('Phân công thợ đan', `Đã chỉ định ${technician} cho phiếu #${id}`, 'success');
    },

    // Customers
    customers: initialCustomers,
    updateCustomer: (id, customerData) => {
      set((state) => ({
        customers: state.customers.map((c) => (c.id === id ? { ...c, ...customerData } : c)),
      }));
      get().addToast('Cập nhật khách hàng!', 'Thông tin khách hàng đã được lưu.', 'success');
    },

    // Messages
    conversations: initialConversations,
    activeConversationId: 'conv-1',
    setActiveConversationId: (id) => {
      set((state) => ({
        activeConversationId: id,
        conversations: state.conversations.map((c) => (c.id === id ? { ...c, unreadCount: 0 } : c)),
      }));
    },
    sendMessage: (conversationId, text) => {
      if (!text.trim()) return;
      const newMsg = {
        id: `msg-${Date.now()}`,
        senderId: 'admin',
        text: text.trim(),
        timestamp: new Intl.DateTimeFormat('vi-VN', { hour: '2-digit', minute: '2-digit' }).format(new Date()),
        isMe: true,
      };
      set((state) => ({
        conversations: state.conversations.map((c) => {
          if (c.id === conversationId) {
            return {
              ...c,
              lastMessage: text.trim(),
              lastMessageTime: newMsg.timestamp,
              messages: [...c.messages, newMsg],
            };
          }
          return c;
        }),
      }));
    },

    // Settings
    settings: initialSettings,
    updateSettings: (section, values) => {
      set((state) => ({
        settings: {
          ...state.settings,
          [section]: {
            ...state.settings[section],
            ...values,
          },
        },
      }));
      get().addToast('Lưu cài đặt thành công!', 'Các thay đổi đã được áp dụng vào hệ thống.', 'success');
    },

    // Toasts
    toasts: [],
    addToast: (title, message, type = 'success', duration = 3500) => {
      const id = `toast-${Date.now()}-${Math.random().toString(36).substr(2, 4)}`;
      const toast: ToastNotification = { id, title, message, type, duration };
      set((state) => ({ toasts: [...state.toasts, toast] }));

      setTimeout(() => {
        get().removeToast(id);
      }, duration);
    },
    removeToast: (id) => {
      set((state) => ({ toasts: state.toasts.filter((t) => t.id !== id) }));
    },
  };
});
