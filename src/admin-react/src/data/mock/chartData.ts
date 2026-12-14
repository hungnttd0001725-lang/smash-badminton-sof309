/**
 * chartData.ts — Dữ liệu chart tạm thời cho Analytics & Dashboard
 *
 * NOTE: Đây là dữ liệu THỐNG KÊ CHART tổng hợp (doanh thu, đơn hàng, danh mục...)
 * KHÁC với dữ liệu khách hàng/tin nhắn đã được kết nối API thực.
 *
 * TODO: Khi Java backend có endpoint /admin/api/analytics/*, thay thế bằng AnalyticsAPI calls
 * Xem: src/lib/api.ts > AnalyticsAPI
 */

import type { RevenueDataPoint, CategorySales, TopProduct, AnalyticsSummary } from '../../types/index';

// ─── Analytics Summary (từ dashboard DAO — cập nhật khi backend ready) ─────────
export const mockAnalyticsSummary: AnalyticsSummary = {
  totalRevenue: 128_600_000, totalOrders: 247, totalCustomers: 189, totalProducts: 100,
  revenueGrowth: 18.4, ordersGrowth: 12.1, customersGrowth: 9.3, productsGrowth: 5.0,
};

// ─── Revenue Chart Data ────────────────────────────────────────────────────────
function genRevenue(days: number): RevenueDataPoint[] {
  // Seed cố định để tránh re-render random mỗi lần load
  const seeds = [7.2, 4.1, 6.8, 3.9, 8.5, 5.3, 7.7, 4.4, 6.1, 3.5,
                 8.2, 5.9, 7.4, 4.7, 6.6, 3.3, 8.8, 5.1, 7.0, 4.9,
                 6.3, 8.1, 5.7, 7.9, 4.2, 6.4, 3.8, 8.3, 5.5, 7.1];
  const result: RevenueDataPoint[] = [];
  const base = new Date('2026-09-28');
  for (let i = days - 1; i >= 0; i--) {
    const d = new Date(base);
    d.setDate(d.getDate() - i);
    const s = seeds[i % seeds.length];
    result.push({
      date: d.toISOString().split('T')[0],
      revenue: Math.floor(s * 1_000_000 + 1_500_000),
      orders: Math.floor(s * 1.8 + 3),
    });
  }
  return result;
}

export const revenueData7Days  = genRevenue(7);
export const revenueData30Days = genRevenue(30);
export const revenueData90Days = genRevenue(90);
export const revenueData365Days = genRevenue(365);

// ─── Category Sales (từ dữ liệu SAN_PHAM 100 sản phẩm 5 hãng) ──────────────
export const categorySales: CategorySales[] = [
  { category: 'Vợt Yonex',  revenue: 32_800_000, percentage: 25.5 },
  { category: 'Vợt Victor', revenue: 28_600_000, percentage: 22.2 },
  { category: 'Vợt Li-Ning',revenue: 26_400_000, percentage: 20.5 },
  { category: 'Vợt Mizuno', revenue: 22_100_000, percentage: 17.2 },
  { category: 'Vợt Apacs',  revenue: 18_700_000, percentage: 14.6 },
];

// ─── Top Products (từ SAN_PHAM trong database.sql — MaSanPham khớp) ──────────
export const topProducts: TopProduct[] = [
  { id: 36, name: 'Yonex Astrox 88D Pro',    sales: 42, revenue: 130_200_000, imageUrl: 'https://placehold.co/40x40/059669/white?text=YX' },
  { id: 27, name: 'Victor Hypernano X 900',  sales: 35, revenue: 171_850_000, imageUrl: 'https://placehold.co/40x40/10b981/white?text=VC' },
  { id: 51, name: 'Li-Ning Tectonic 9',      sales: 28, revenue: 117_600_000, imageUrl: 'https://placehold.co/40x40/6ee7b7/slate?text=LN' },
  { id: 84, name: 'Victor Auraspeed 98K',    sales: 25, revenue: 120_500_000, imageUrl: 'https://placehold.co/40x40/059669/white?text=V2' },
  { id: 12, name: 'Yonex Astrox 100 ZZ',    sales: 55, revenue: 57_200_000,  imageUrl: 'https://placehold.co/40x40/059669/white?text=Y1' },
];
