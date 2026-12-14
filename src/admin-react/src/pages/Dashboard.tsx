import React, { useEffect, useMemo } from 'react';
import { useNavigate } from 'react-router-dom';
import {
  TrendingUp, TrendingDown, DollarSign, ShoppingBag, Users, Package,
  ArrowUpRight, Clock, AlertCircle, CheckCircle2, ChevronRight, Plus
} from 'lucide-react';
import {
  ResponsiveContainer, AreaChart, Area, XAxis, YAxis, Tooltip,
  PieChart, Pie, Cell, Legend
} from 'recharts';
import { useOrderStore, useCustomerStore } from '../store';
import { useProductStore } from '../store/useProductStore';
import { formatCurrency, formatNumber, formatDateTime } from '../lib/utils';
import { Badge } from '../components/common';

const PIE_COLORS = ['#059669', '#10b981', '#34d399', '#6ee7b7', '#0284c7', '#f59e0b'];

const STATUS_BADGE_MAP: Record<string, 'green' | 'yellow' | 'blue' | 'red' | 'gray'> = {
  'Hoàn thành': 'green',
  'Đang giao hàng': 'blue',
  'Đang xử lý': 'yellow',
  'Chờ xác nhận': 'orange' as any,
  'Đã hủy': 'red',
};

export default function Dashboard() {
  const navigate = useNavigate();
  const { orders, fetchOrders } = useOrderStore();
  const { products, fetchProducts } = useProductStore();
  const { customers, fetchCustomers } = useCustomerStore();

  useEffect(() => {
    fetchOrders();
    fetchProducts();
    fetchCustomers();
  }, [fetchOrders, fetchProducts, fetchCustomers]);

  const totalRevenue = useMemo(() => {
    return orders
      .filter((o) => o.status === 'Hoàn thành')
      .reduce((sum, o) => sum + (o.total || 0), 0);
  }, [orders]);

  const summary = {
    totalRevenue,
    totalOrders: orders.length,
    totalCustomers: customers.length,
    totalProducts: products.length || 100,
    revenueGrowth: 0,
    ordersGrowth: 0,
    customersGrowth: 0,
    productsGrowth: 0,
  };

  const revenueChartData = useMemo(() => {
    const dates: Record<string, { date: string; revenue: number; orders: number }> = {};
    const base = new Date();
    for (let i = 6; i >= 0; i--) {
      const d = new Date(base);
      d.setDate(d.getDate() - i);
      const k = d.toISOString().split('T')[0];
      dates[k] = { date: k, revenue: 0, orders: 0 };
    }
    orders.forEach((o) => {
      const d = o.createdAt ? o.createdAt.split('T')[0] : '';
      if (dates[d] && o.status === 'Hoàn thành') {
        dates[d].revenue += o.total || 0;
        dates[d].orders += 1;
      }
    });
    return Object.values(dates);
  }, [orders]);

  const dynamicCategorySales = useMemo(() => {
    const defaultCats = [
      { category: 'Vợt Yonex', count: 20 },
      { category: 'Vợt Victor', count: 20 },
      { category: 'Vợt Li-Ning', count: 20 },
      { category: 'Vợt Mizuno', count: 20 },
      { category: 'Vợt Apacs', count: 20 },
    ];
    const total = defaultCats.reduce((a, b) => a + b.count, 0);
    return defaultCats.map((c) => ({
      category: c.category,
      revenue: 0,
      percentage: Math.round((c.count / total) * 100),
    }));
  }, []);

  const pendingOrdersCount = orders.filter((o) => o.status === 'Chờ xác nhận').length;
  const recentOrders = orders.slice(0, 5);
  const lowStockProducts = products.filter(p => p.stock <= 5);

  const STATS_CARDS = [
    {
      title: 'Tổng doanh thu',
      value: formatCurrency(summary.totalRevenue),
      growth: summary.revenueGrowth,
      icon: DollarSign,
      color: 'text-emerald-600 dark:text-emerald-400',
      bgColor: 'bg-emerald-50 dark:bg-emerald-950/40 border-emerald-200 dark:border-emerald-800/50',
    },
    {
      title: 'Tổng đơn hàng',
      value: formatNumber(summary.totalOrders),
      growth: summary.ordersGrowth,
      icon: ShoppingBag,
      color: 'text-blue-600 dark:text-blue-400',
      bgColor: 'bg-blue-50 dark:bg-blue-950/40 border-blue-200 dark:border-blue-800/50',
    },
    {
      title: 'Khách hàng',
      value: formatNumber(summary.totalCustomers),
      growth: summary.customersGrowth,
      icon: Users,
      color: 'text-purple-600 dark:text-purple-400',
      bgColor: 'bg-purple-50 dark:bg-purple-950/40 border-purple-200 dark:border-purple-800/50',
    },
    {
      title: 'Sản phẩm hoạt động',
      value: formatNumber(products.length || summary.totalProducts),
      growth: summary.productsGrowth,
      icon: Package,
      color: 'text-amber-600 dark:text-amber-400',
      bgColor: 'bg-amber-50 dark:bg-amber-950/40 border-amber-200 dark:border-amber-800/50',
    },
  ];

  return (
    <div className="space-y-6">
      {/* Welcome Banner */}
      <div className="relative overflow-hidden rounded-2xl bg-gradient-to-r from-brand-700 via-brand-600 to-emerald-500 p-6 md:p-8 text-white shadow-soft">
        <div className="relative z-10 max-w-xl">
          <div className="inline-flex items-center gap-1.5 px-3 py-1 rounded-full bg-white/15 backdrop-blur-md text-xs font-semibold mb-3">
            🏸 BadmintonShop Management Hub
          </div>
          <h2 className="text-2xl md:text-3xl font-extrabold tracking-tight">
            Xin chào, Quản Trị Viên!
          </h2>
          <p className="mt-2 text-sm text-emerald-100 leading-relaxed">
            Hôm nay có <span className="font-bold text-white">{pendingOrdersCount} đơn hàng mới</span> cần xử lý và <span className="font-bold text-white">{lowStockProducts.length} sản phẩm</span> sắp hết hàng. Chúc một ngày bán hàng năng suất!
          </p>
          <div className="mt-4 flex flex-wrap gap-2.5">
            <button
              onClick={() => navigate('/products')}
              className="inline-flex items-center gap-1.5 px-4 py-2 bg-white text-brand-700 font-semibold text-xs rounded-xl shadow-sm hover:bg-emerald-50 transition-all"
            >
              <Plus size={15} /> Thêm sản phẩm
            </button>
            <button
              onClick={() => navigate('/orders')}
              className="inline-flex items-center gap-1.5 px-4 py-2 bg-brand-800/50 hover:bg-brand-800 text-white font-medium text-xs rounded-xl backdrop-blur-md border border-white/10 transition-all"
            >
              Xem đơn hàng <ChevronRight size={14} />
            </button>
          </div>
        </div>
        <div className="absolute right-0 top-0 bottom-0 w-1/3 opacity-10 pointer-events-none flex items-center justify-center">
          <span className="text-[180px]">🏸</span>
        </div>
      </div>

      {/* 4 Stats Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        {STATS_CARDS.map((stat, i) => {
          const Icon = stat.icon;
          const isPositive = stat.growth >= 0;
          return (
            <div
              key={i}
              className="card p-5 border border-slate-200/80 dark:border-slate-800 hover:shadow-card transition-all"
            >
              <div className="flex items-center justify-between">
                <span className="text-xs font-medium text-slate-500 dark:text-slate-400">
                  {stat.title}
                </span>
                <div className={`w-10 h-10 rounded-xl flex items-center justify-center border ${stat.bgColor}`}>
                  <Icon className={stat.color} size={20} />
                </div>
              </div>
              <div className="mt-3">
                <div className="text-2xl font-bold text-slate-900 dark:text-white">
                  {stat.value}
                </div>
                <div className="mt-1 flex items-center gap-1.5 text-xs">
                  <span className={`inline-flex items-center font-semibold ${isPositive ? 'text-emerald-600 dark:text-emerald-400' : 'text-red-600 dark:text-red-400'}`}>
                    {isPositive ? <TrendingUp size={13} className="mr-0.5" /> : <TrendingDown size={13} className="mr-0.5" />}
                    {isPositive ? `+${stat.growth}%` : `${stat.growth}%`}
                  </span>
                  <span className="text-slate-400 dark:text-slate-500">so với tháng trước</span>
                </div>
              </div>
            </div>
          );
        })}
      </div>

      {/* Charts Row */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Revenue Area Chart */}
        <div className="card p-6 lg:col-span-2">
          <div className="flex items-center justify-between mb-4">
            <div>
              <h3 className="text-base font-semibold text-slate-900 dark:text-white">
                Biểu đồ Doanh thu (7 ngày gần nhất)
              </h3>
              <p className="text-xs text-slate-500 dark:text-slate-400">
                Theo dõi biến động dòng tiền và số lượng đơn hàng
              </p>
            </div>
            <button
              onClick={() => navigate('/analytics')}
              className="text-xs font-semibold text-brand-600 hover:text-brand-700 dark:text-brand-400 flex items-center gap-1"
            >
              Chi tiết <ArrowUpRight size={14} />
            </button>
          </div>
          <div className="h-72 w-full">
            <ResponsiveContainer width="100%" height="100%">
              <AreaChart data={revenueChartData} margin={{ top: 10, right: 10, left: 0, bottom: 0 }}>
                <defs>
                  <linearGradient id="colorRev" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="#059669" stopOpacity={0.4} />
                    <stop offset="95%" stopColor="#059669" stopOpacity={0} />
                  </linearGradient>
                </defs>
                <XAxis
                  dataKey="date"
                  tickFormatter={(val) => {
                    const parts = val.split('-');
                    return `${parts[2]}/${parts[1]}`;
                  }}
                  stroke="#94a3b8"
                  fontSize={11}
                  tickLine={false}
                />
                <YAxis
                  stroke="#94a3b8"
                  fontSize={11}
                  tickLine={false}
                  tickFormatter={(val) => `${(val / 1000000).toFixed(0)}Tr`}
                />
                <Tooltip
                  formatter={(val: any) => [formatCurrency(Number(val)), 'Doanh thu']}
                  labelFormatter={(lbl) => `Ngày ${lbl}`}
                  contentStyle={{
                    backgroundColor: 'rgba(15, 23, 42, 0.9)',
                    borderRadius: '8px',
                    color: '#fff',
                    border: 'none',
                    fontSize: '12px',
                  }}
                />
                <Area
                  type="monotone"
                  dataKey="revenue"
                  stroke="#059669"
                  strokeWidth={2.5}
                  fillOpacity={1}
                  fill="url(#colorRev)"
                />
              </AreaChart>
            </ResponsiveContainer>
          </div>
        </div>

        {/* Category Share Donut */}
        <div className="card p-6 flex flex-col justify-between">
          <div>
            <h3 className="text-base font-semibold text-slate-900 dark:text-white">
              Cơ cấu Doanh số
            </h3>
            <p className="text-xs text-slate-500 dark:text-slate-400 mb-4">
              Tỷ trọng doanh thu theo danh mục
            </p>
            <div className="h-52 w-full">
              <ResponsiveContainer width="100%" height="100%">
                <PieChart>
                  <Pie
                    data={dynamicCategorySales}
                    dataKey="percentage"
                    nameKey="category"
                    cx="50%"
                    cy="50%"
                    innerRadius={50}
                    outerRadius={80}
                    paddingAngle={3}
                  >
                    {dynamicCategorySales.map((_, index) => (
                      <Cell key={`cell-${index}`} fill={PIE_COLORS[index % PIE_COLORS.length]} />
                    ))}
                  </Pie>
                  <Tooltip
                    formatter={(val: any) => [`${val}%`, 'Tỷ trọng']}
                    contentStyle={{
                      backgroundColor: 'rgba(15, 23, 42, 0.9)',
                      borderRadius: '8px',
                      color: '#fff',
                      border: 'none',
                      fontSize: '12px',
                    }}
                  />
                </PieChart>
              </ResponsiveContainer>
            </div>
          </div>
          <div className="grid grid-cols-2 gap-2 mt-2 pt-2 border-t border-slate-100 dark:border-slate-800 text-xs">
            {dynamicCategorySales.slice(0, 4).map((c, i) => (
              <div key={i} className="flex items-center gap-1.5">
                <span className="w-2.5 h-2.5 rounded-full" style={{ backgroundColor: PIE_COLORS[i] }} />
                <span className="truncate text-slate-600 dark:text-slate-400">{c.category}</span>
                <span className="ml-auto font-semibold text-slate-900 dark:text-white">{c.percentage}%</span>
              </div>
            ))}
          </div>
        </div>
      </div>

      {/* 2-Column: Recent Orders & Top Products */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Recent Orders (2 cols) */}
        <div className="card p-6 lg:col-span-2">
          <div className="flex items-center justify-between mb-4">
            <div>
              <h3 className="text-base font-semibold text-slate-900 dark:text-white">
                Đơn hàng gần đây
              </h3>
              <p className="text-xs text-slate-500 dark:text-slate-400">
                Các đơn đặt hàng mới nhất cần theo dõi và xử lý
              </p>
            </div>
            <button
              onClick={() => navigate('/orders')}
              className="btn-secondary py-1 px-3 text-xs"
            >
              Xem tất cả ({orders.length})
            </button>
          </div>

          <div className="overflow-x-auto">
            <table className="w-full text-left text-xs">
              <thead className="bg-slate-50 dark:bg-slate-800/50 text-slate-500 uppercase tracking-wider font-semibold">
                <tr>
                  <th className="py-2.5 px-3">Mã đơn</th>
                  <th className="py-2.5 px-3">Khách hàng</th>
                  <th className="py-2.5 px-3">Tổng tiền</th>
                  <th className="py-2.5 px-3">Trạng thái</th>
                  <th className="py-2.5 px-3">Thời gian</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100 dark:divide-slate-800">
                {recentOrders.length === 0 ? (
                  <tr>
                    <td colSpan={5} className="py-8 text-center text-slate-400">
                      Chưa có đơn hàng nào phát sinh từ hệ thống
                    </td>
                  </tr>
                ) : (
                  recentOrders.map((order) => (
                    <tr
                      key={order.id}
                      onClick={() => navigate('/orders')}
                      className="hover:bg-slate-50/80 dark:hover:bg-slate-800/40 cursor-pointer transition-colors"
                    >
                      <td className="py-3 px-3 font-semibold text-brand-600 dark:text-brand-400">
                        {order.code}
                      </td>
                      <td className="py-3 px-3">
                        <div className="font-medium text-slate-900 dark:text-white">
                          {order.customerName}
                        </div>
                        <div className="text-[11px] text-slate-400">
                          {order.items.length} món
                        </div>
                      </td>
                      <td className="py-3 px-3 font-semibold text-slate-900 dark:text-white">
                        {formatCurrency(order.total)}
                      </td>
                      <td className="py-3 px-3">
                        <Badge variant={STATUS_BADGE_MAP[order.status] ?? 'gray'}>
                          {order.status}
                        </Badge>
                      </td>
                      <td className="py-3 px-3 text-slate-400 text-[11px]">
                        {formatDateTime(order.createdAt)}
                      </td>
                    </tr>
                  ))
                )}
              </tbody>
            </table>
          </div>
        </div>

        {/* Top Products & Alerts */}
        <div className="space-y-6">
          {/* Top Products */}
          <div className="card p-6">
            <div className="flex items-center justify-between mb-4">
              <h3 className="text-base font-semibold text-slate-900 dark:text-white">
                Sản phẩm bán chạy
              </h3>
              <button
                onClick={() => navigate('/products')}
                className="text-xs text-brand-600 dark:text-brand-400 hover:underline"
              >
                Quản lý kho
              </button>
            </div>
            <div className="space-y-3">
              {products.length === 0 ? (
                <div className="py-6 text-center text-xs text-slate-400">
                  Chưa có sản phẩm nào phát sinh lượt bán thực tế
                </div>
              ) : (
                products.slice(0, 4).map((p, i) => (
                  <div key={p.id} className="flex items-center gap-3">
                    <span className="w-5 text-xs font-bold text-slate-400">#{i + 1}</span>
                    <div className="w-9 h-9 rounded-lg bg-slate-100 dark:bg-slate-800 flex items-center justify-center font-bold text-xs text-brand-600">
                      🏸
                    </div>
                    <div className="flex-1 min-w-0">
                      <p className="text-xs font-semibold text-slate-900 dark:text-white truncate">
                        {p.name}
                      </p>
                      <p className="text-[11px] text-slate-400">
                        Kho: {p.stock} • {formatCurrency(p.price)}
                      </p>
                    </div>
                  </div>
                ))
              )}
            </div>
          </div>

          {/* Low Stock Warning */}
          {lowStockProducts.length > 0 && (
            <div className="card p-5 border-amber-200 dark:border-amber-900/40 bg-amber-50/50 dark:bg-amber-950/20">
              <div className="flex items-start gap-3">
                <AlertCircle className="text-amber-600 flex-shrink-0 mt-0.5" size={18} />
                <div>
                  <h4 className="text-xs font-bold text-amber-900 dark:text-amber-200 uppercase tracking-wide">
                    Cảnh báo tồn kho ({lowStockProducts.length})
                  </h4>
                  <p className="text-xs text-amber-800/80 dark:text-amber-300/80 mt-1">
                    Một số sản phẩm đang ở mức tồn kho thấp (&le; 5 sản phẩm). Cần nhập hàng bổ sung sớm.
                  </p>
                  <div className="mt-2 space-y-1">
                    {lowStockProducts.slice(0, 2).map((item) => (
                      <div key={item.id} className="text-xs flex justify-between font-medium text-amber-900 dark:text-amber-200">
                        <span className="truncate max-w-[180px]">{item.name}</span>
                        <span className="font-bold">Còn {item.stock}</span>
                      </div>
                    ))}
                  </div>
                </div>
              </div>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
