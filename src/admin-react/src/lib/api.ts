/**
 * api.ts — Centralized API Service Layer
 * React Admin Panel kết nối trực tiếp với Java Backend qua REST API
 *
 * Backend base URL: http://localhost:8080/badmintonshop.vn
 * Tất cả API endpoints đều yêu cầu session admin hợp lệ (set-cookie từ /login)
 */

const BASE_URL = 'http://localhost:8080/badmintonshop.vn';

/** Wrapper fetch với error handling chuẩn */
async function apiFetch<T>(path: string, options?: RequestInit): Promise<T> {
  const res = await fetch(`${BASE_URL}${path}`, {
    credentials: 'include', // gửi cookie session Java
    headers: { 'Content-Type': 'application/json', ...(options?.headers ?? {}) },
    ...options,
  });
  if (!res.ok) {
    const text = await res.text().catch(() => res.statusText);
    throw new Error(`API ${path} — ${res.status}: ${text}`);
  }
  return res.json() as Promise<T>;
}

// ─── Dashboard ────────────────────────────────────────────────────────────────
export const DashboardAPI = {
  getSummary: () => apiFetch('/admin/api/dashboard/summary'),
  getRecentOrders: () => apiFetch('/admin/api/dashboard/recent-orders'),
};

// ─── Products ─────────────────────────────────────────────────────────────────
export const ProductAPI = {
  getAll:  (params?: string) => apiFetch(`/admin/api/products${params ? '?' + params : ''}`),
  getById: (id: number)      => apiFetch(`/admin/api/products/${id}`),
  create:  (data: unknown)   => apiFetch('/admin/api/products', { method: 'POST', body: JSON.stringify(data) }),
  update:  (id: number, data: unknown) => apiFetch(`/admin/api/products/${id}`, { method: 'PUT', body: JSON.stringify(data) }),
  delete:  (id: number)      => apiFetch(`/admin/api/products/${id}`, { method: 'DELETE' }),
};

// ─── Categories ───────────────────────────────────────────────────────────────
export const CategoryAPI = {
  getAll:  () => apiFetch('/admin/api/categories'),
  create:  (data: unknown) => apiFetch('/admin/api/categories', { method: 'POST', body: JSON.stringify(data) }),
  update:  (id: number, data: unknown) => apiFetch(`/admin/api/categories/${id}`, { method: 'PUT', body: JSON.stringify(data) }),
  delete:  (id: number) => apiFetch(`/admin/api/categories/${id}`, { method: 'DELETE' }),
};

// ─── Orders ───────────────────────────────────────────────────────────────────
export const OrderAPI = {
  getAll:       (params?: string) => apiFetch(`/admin/api/orders${params ? '?' + params : ''}`),
  getById:      (id: number)      => apiFetch(`/admin/api/orders/${id}`),
  updateStatus: (id: number, status: string) =>
    apiFetch(`/admin/api/orders/${id}/status`, { method: 'PUT', body: JSON.stringify({ status }) }),
};

// ─── Customers / Users (NGUOI_DUNG) ──────────────────────────────────────────
export const CustomerAPI = {
  /** Lấy toàn bộ NGUOI_DUNG từ bảng NGUOI_DUNG (tất cả vai trò) */
  getAll: (params?: string) => apiFetch(`/admin/api/users${params ? '?' + params : ''}`),
  getById: (id: number)     => apiFetch(`/admin/api/users/${id}`),
  update:  (id: number, data: unknown) =>
    apiFetch(`/admin/api/users/${id}`, { method: 'PUT', body: JSON.stringify(data) }),
  updateStatus: (id: number, status: string) =>
    apiFetch(`/admin/api/users/${id}/status`, { method: 'PUT', body: JSON.stringify({ status }) }),
};

// ─── Messages / Contacts (LIEN_HE) ───────────────────────────────────────────
export const MessageAPI = {
  /** Lấy tất cả liên hệ từ bảng LIEN_HE */
  getAll:   () => apiFetch('/admin/api/contacts'),
  getById:  (id: number) => apiFetch(`/admin/api/contacts/${id}`),
  markRead: (id: number) =>
    apiFetch(`/admin/api/contacts/${id}/status`, { method: 'PUT', body: JSON.stringify({ status: 1 }) }),
  reply:    (id: number, content: string) =>
    apiFetch(`/admin/api/contacts/${id}/reply`, { method: 'POST', body: JSON.stringify({ content }) }),
};

// ─── Analytics ────────────────────────────────────────────────────────────────
export const AnalyticsAPI = {
  getRevenue:    (period: string) => apiFetch(`/admin/api/analytics/revenue?period=${period}`),
  getTopProducts: ()              => apiFetch('/admin/api/analytics/top-products'),
  getCategorySales: ()            => apiFetch('/admin/api/analytics/category-sales'),
  getSummary:    ()               => apiFetch('/admin/api/analytics/summary'),
};

// ─── Settings / System Config ─────────────────────────────────────────────────
export const SettingsAPI = {
  getAll:  () => apiFetch('/admin/api/system-config'),
  update:  (key: string, value: string) =>
    apiFetch(`/admin/api/system-config/${key}`, { method: 'PUT', body: JSON.stringify({ value }) }),
};
