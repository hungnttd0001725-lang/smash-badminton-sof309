import React, { useState } from 'react';
import { useStore } from '@/store/useStore';
import { formatCurrency, formatNumber } from '@/lib/utils';
import { Badge } from '@/components/common/Badge';
import {
  TrendingUp,
  TrendingDown,
  DollarSign,
  ShoppingCart,
  Users,
  Package,
  ArrowUpRight,
  Plus,
  Download,
  Calendar,
  Sparkles,
  ExternalLink,
} from 'lucide-react';
import {
  AreaChart,
  Area,
  BarChart,
  Bar,
  PieChart,
  Pie,
  Cell,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
} from 'recharts';
import { revenueAnalytics, categoryAnalytics } from '@/data/mockData';
import { useNavigate } from 'react-router-dom';

export const Dashboard: React.FC = () => {
  const { products, orders, customers, addToast } = useStore();
  const [timeRange, setTimeRange] = useState<'week' | 'month' | 'year'>('month');
  const navigate = useNavigate();

  // Metrics calculation
  const totalRevenue = orders
    .filter((o) => o.paymentStatus === 'paid')
    .reduce((acc, o) => acc + o.totalAmount, 0);

  const totalOrdersCount = orders.length;
  const totalCustomersCount = customers.length;
  const inStockProductsCount = products.filter((p) => p.status === 'in_stock').length;

  const stats = [
    {
      title: 'Tổng doanh thu',
      value: formatCurrency(totalRevenue),
      change: '+18.4%',
      isPositive: true,
      description: 'so với tháng trước',
      icon: DollarSign,
      color: 'from-emerald-500 to-teal-600',
    },
    {
      title: 'Đơn hàng mới',
      value: formatNumber(totalOrdersCount),
      change: '+12.5%',
      isPositive: true,
      description: '14 đơn đang xử lý',
      icon: ShoppingCart,
      color: 'from-brand-500 to-indigo-600',
    },
    {
      title: 'Khách hàng',
      value: formatNumber(totalCustomersCount),
      change: '+8.2%',
      isPositive: true,
      description: '28 khách hàng VIP',
      icon: Users,
      color: 'from-indigo-500 to-purple-600',
    },
    {
      title: 'Sản phẩm khả dụng',
      value: formatNumber(inStockProductsCount),
      change: '-2.1%',
      isPositive: false,
      description: '2 sản phẩm sắp hết hàng',
      icon: Package,
      color: 'from-amber-500 to-orange-600',
    },
  ];

  // Top selling products sorted by salesCount
  const topProducts = [...products]
    .sort((a, b) => b.salesCount - a.salesCount)
    .slice(0, 5);

  // Recent 5 orders
  const recentOrders = [...orders].slice(0, 5);

  const getOrderStatusBadge = (status?: string) => {
    switch (status) {
      case 'completed':
        return <Badge variant="success" dot>Hoàn thành</Badge>;
      case 'shipping':
        return <Badge variant="purple" dot>Đang giao</Badge>;
      case 'processing':
        return <Badge variant="warning" dot>Đang xử lý</Badge>;
      case 'pending':
        return <Badge variant="neutral" dot>Chờ duyệt</Badge>;
      case 'cancelled':
        return <Badge variant="danger" dot>Đã hủy</Badge>;
      default:
        return <Badge variant="neutral">{status || 'Chờ duyệt'}</Badge>;
    }
  };

  const getPaymentBadge = (status?: string) => {
    switch (status) {
      case 'paid':
        return <Badge variant="success">Đã thanh toán</Badge>;
      case 'unpaid':
        return <Badge variant="warning">Chưa thanh toán</Badge>;
      case 'refunded':
        return <Badge variant="danger">Đã hoàn tiền</Badge>;
      default:
    }
  };

  return (
    <div className="space-y-6 sm:space-y-8 animate-in fade-in duration-300">
      {/* Welcome Banner */}
      <div className="relative overflow-hidden rounded-2xl bg-gradient-to-r from-brand-900 via-indigo-950 to-slate-900 p-6 sm:p-8 text-white shadow-xl shadow-brand-950/20 border border-brand-800/40">
        <div className="relative z-10 flex flex-col md:flex-row md:items-center md:justify-between gap-6">
          <div className="space-y-2">
            <div className="inline-flex items-center gap-2 px-3 py-1 rounded-full bg-brand-500/20 text-brand-300 border border-brand-500/30 text-xs font-semibold backdrop-blur-md">
              <Sparkles className="w-3.5 h-3.5 text-brand-300" />
              <span>Hệ thống Quản Trị Cửa Hàng Cầu Lông Chuyên Nghiệp 2026</span>
            </div>
            <h1 className="text-2xl sm:text-3xl font-extrabold tracking-tight">
              Xin chào, Quản trị viên! 👋
            </h1>
            <p className="text-sm text-brand-200/80 max-w-xl">
              Cửa hàng hôm nay ghi nhận mức tăng trưởng doanh thu ấn tượng. Hãy kiểm tra các đơn hàng mới cần giao và phản hồi tin nhắn của khách hàng.
            </p>
          </div>

          <div className="flex flex-wrap items-center gap-3">
            <button
              onClick={() => navigate('/products')}
              className="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl bg-white text-slate-900 hover:bg-slate-100 font-semibold text-xs sm:text-sm shadow-md transition-all active:scale-95"
            >
              <Plus className="w-4 h-4 text-brand-600" />
              <span>Thêm sản phẩm</span>
            </button>
            <button
              onClick={() => {
                addToast('Đang xuất báo cáo', 'File Excel tổng hợp đang được tạo...', 'info');
              }}
              className="inline-flex items-center gap-2 px-4 py-2.5 rounded-xl bg-white/10 hover:bg-white/20 text-white font-semibold text-xs sm:text-sm backdrop-blur-md border border-white/20 transition-all active:scale-95"
            >
              <Download className="w-4 h-4" />
              <span>Xuất dữ liệu</span>
            </button>
          </div>
        </div>

        {/* Ambient Glows */}
        <div className="absolute -top-24 -right-24 w-80 h-80 rounded-full bg-brand-500/20 blur-3xl pointer-events-none" />
        <div className="absolute -bottom-24 -left-24 w-80 h-80 rounded-full bg-indigo-500/20 blur-3xl pointer-events-none" />
      </div>

      {/* 4 Metric Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4 sm:gap-6">
        {stats.map((stat, idx) => {
          const Icon = stat.icon;
          return (
            <div
              key={idx}
              className="p-5 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs hover:shadow-card transition-all"
            >
              <div className="flex items-center justify-between">
                <span className="text-xs font-bold uppercase tracking-wider text-slate-400 dark:text-slate-500">
                  {stat.title}
                </span>
                <div
                  className={`flex items-center justify-center w-10 h-10 rounded-xl bg-gradient-to-tr ${stat.color} text-white shadow-md`}
                >
                  <Icon className="w-5 h-5" />
                </div>
              </div>

              <div className="mt-4">
                <div className="text-2xl font-extrabold text-slate-900 dark:text-white tracking-tight">
                  {stat.value}
                </div>
                <div className="flex items-center gap-1.5 mt-2 text-xs">
                  <span
                    className={`inline-flex items-center font-bold ${
                      stat.isPositive
                        ? 'text-emerald-600 dark:text-emerald-400'
                        : 'text-rose-600 dark:text-rose-400'
                    }`}
                  >
                    {stat.isPositive ? (
                      <TrendingUp className="w-3.5 h-3.5 mr-0.5" />
                    ) : (
                      <TrendingDown className="w-3.5 h-3.5 mr-0.5" />
                    )}
                    {stat.change}
                  </span>
                  <span className="text-slate-400 dark:text-slate-500">
                    {stat.description}
                  </span>
                </div>
              </div>
            </div>
          );
        })}
      </div>

      {/* Analytics Charts Row */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Revenue Trend Area Chart (2 Cols) */}
        <div className="lg:col-span-2 p-6 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
          <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4 pb-6 border-b border-slate-100 dark:border-slate-800">
            <div>
              <h2 className="text-base font-bold text-slate-900 dark:text-white">
                Biểu đồ Doanh thu & Tăng trưởng
              </h2>
              <p className="text-xs text-slate-400 mt-0.5">
                Xu hướng biến động doanh số theo các mốc thời gian
              </p>
            </div>

            {/* Timeframe pill tabs */}
            <div className="inline-flex p-1 rounded-xl bg-slate-100 dark:bg-slate-800 text-xs font-semibold">
              <button
                onClick={() => setTimeRange('week')}
                className={`px-3 py-1.5 rounded-lg transition-all ${
                  timeRange === 'week'
                    ? 'bg-white dark:bg-slate-900 text-slate-900 dark:text-white shadow-xs'
                    : 'text-slate-500 hover:text-slate-900 dark:hover:text-white'
                }`}
              >
                7 Ngày
              </button>
              <button
                onClick={() => setTimeRange('month')}
                className={`px-3 py-1.5 rounded-lg transition-all ${
                  timeRange === 'month'
                    ? 'bg-white dark:bg-slate-900 text-slate-900 dark:text-white shadow-xs'
                    : 'text-slate-500 hover:text-slate-900 dark:hover:text-white'
                }`}
              >
                Theo Tháng
              </button>
              <button
                onClick={() => setTimeRange('year')}
                className={`px-3 py-1.5 rounded-lg transition-all ${
                  timeRange === 'year'
                    ? 'bg-white dark:bg-slate-900 text-slate-900 dark:text-white shadow-xs'
                    : 'text-slate-500 hover:text-slate-900 dark:hover:text-white'
                }`}
              >
                Năm 2026
              </button>
            </div>
          </div>

          {/* Area Chart Container */}
          <div className="h-72 w-full pt-4">
            <ResponsiveContainer width="100%" height="100%">
              <AreaChart data={revenueAnalytics} margin={{ top: 10, right: 10, left: 0, bottom: 0 }}>
                <defs>
                  <linearGradient id="revenueGrad" x1="0" y1="0" x2="0" y2="1">
                    <stop offset="5%" stopColor="#2563eb" stopOpacity={0.4} />
                    <stop offset="95%" stopColor="#2563eb" stopOpacity={0.0} />
                  </linearGradient>
                </defs>
                <CartesianGrid strokeDasharray="3 3" vertical={false} stroke="#334155" opacity={0.15} />
                <XAxis
                  dataKey="name"
                  stroke="#94a3b8"
                  fontSize={11}
                  tickLine={false}
                  axisLine={false}
                />
                <YAxis
                  stroke="#94a3b8"
                  fontSize={11}
                  tickLine={false}
                  axisLine={false}
                  tickFormatter={(val) => `${(val / 1000000).toFixed(0)}M`}
                />
                <Tooltip
                  formatter={(val: number) => [formatCurrency(val), 'Doanh thu']}
                  contentStyle={{
                    backgroundColor: '#0f172a',
                    borderRadius: '12px',
                    borderColor: '#1e293b',
                    color: '#fff',
                    fontSize: '12px',
                    boxShadow: '0 10px 25px -5px rgba(0,0,0,0.3)',
                  }}
                />
                <Area
                  type="monotone"
                  dataKey="revenue"
                  stroke="#2563eb"
                  strokeWidth={3}
                  fillOpacity={1}
                  fill="url(#revenueGrad)"
                />
              </AreaChart>
            </ResponsiveContainer>
          </div>
        </div>

        {/* Category Share Donut Chart (1 Col) */}
        <div className="p-6 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs flex flex-col justify-between">
          <div>
            <h2 className="text-base font-bold text-slate-900 dark:text-white">
              Cơ cấu Ngành hàng
            </h2>
            <p className="text-xs text-slate-400 mt-0.5">
              Tỷ lệ doanh số đóng góp từ từng nhóm sản phẩm
            </p>

            <div className="h-56 w-full mt-4">
              <ResponsiveContainer width="100%" height="100%">
                <PieChart>
                  <Pie
                    data={categoryAnalytics}
                    cx="50%"
                    cy="50%"
                    innerRadius={60}
                    outerRadius={85}
                    paddingAngle={5}
                    dataKey="value"
                  >
                    {categoryAnalytics.map((entry: { color: string; name: string; value: number }, index: number) => (
                      <Cell key={`cell-${index}`} fill={entry.color} />
                    ))}
                  </Pie>
                  <Tooltip
                    formatter={(val: number) => [`${val}%`, 'Tỷ trọng']}
                    contentStyle={{
                      backgroundColor: '#0f172a',
                      borderRadius: '12px',
                      borderColor: '#1e293b',
                      color: '#fff',
                      fontSize: '12px',
                    }}
                  />
                </PieChart>
              </ResponsiveContainer>
            </div>
          </div>

          {/* Legend */}
          <div className="grid grid-cols-2 gap-2 pt-4 border-t border-slate-100 dark:border-slate-800 text-xs">
            {categoryAnalytics.map((cat: { color: string; name: string; value: number }, idx: number) => (
              <div key={idx} className="flex items-center gap-2">
                <span className="w-2.5 h-2.5 rounded-full" style={{ backgroundColor: cat.color }} />
                <span className="text-slate-600 dark:text-slate-300 truncate">{cat.name}:</span>
                <span className="font-bold text-slate-900 dark:text-white ml-auto">{cat.value}%</span>
              </div>
            ))}
          </div>
        </div>
      </div>

      {/* Tables Row: Recent Orders & Top Selling Products */}
      <div className="grid grid-cols-1 lg:grid-cols-3 gap-6">
        {/* Recent Orders (2 Cols) */}
        <div className="lg:col-span-2 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs overflow-hidden">
          <div className="flex items-center justify-between p-6 border-b border-slate-100 dark:border-slate-800">
            <div>
              <h2 className="text-base font-bold text-slate-900 dark:text-white">
                Đơn hàng gần đây
              </h2>
              <p className="text-xs text-slate-400 mt-0.5">
                Các giao dịch mua sắm mới nhất từ khách hàng
              </p>
            </div>
            <button
              onClick={() => navigate('/orders')}
              className="inline-flex items-center gap-1 text-xs font-bold text-brand-600 dark:text-brand-400 hover:underline"
            >
              <span>Xem tất cả</span>
              <ArrowUpRight className="w-4 h-4" />
            </button>
          </div>

          <div className="overflow-x-auto">
            <table className="w-full text-left text-xs">
              <thead className="bg-slate-50 dark:bg-slate-800/60 text-slate-500 dark:text-slate-400 font-bold uppercase tracking-wider border-b border-slate-100 dark:border-slate-800">
                <tr>
                  <th className="py-3 px-4">Mã đơn</th>
                  <th className="py-3 px-4">Khách hàng</th>
                  <th className="py-3 px-4">Tổng tiền</th>
                  <th className="py-3 px-4">Thanh toán</th>
                  <th className="py-3 px-4">Trạng thái</th>
                </tr>
              </thead>
              <tbody className="divide-y divide-slate-100 dark:divide-slate-800">
                {recentOrders.map((order) => (
                  <tr
                    key={order.id}
                    onClick={() => navigate('/orders')}
                    className="hover:bg-slate-50 dark:hover:bg-slate-800/40 transition-colors cursor-pointer"
                  >
                    <td className="py-3.5 px-4 font-bold text-brand-600 dark:text-brand-400">
                      {order.orderNumber}
                    </td>
                    <td className="py-3.5 px-4">
                      <div className="font-semibold text-slate-900 dark:text-white">
                        {order.customerName}
                      </div>
                      <div className="text-[11px] text-slate-400">{order.customerPhone}</div>
                    </td>
                    <td className="py-3.5 px-4 font-extrabold text-slate-900 dark:text-white">
                      {formatCurrency(order.totalAmount)}
                    </td>
                    <td className="py-3.5 px-4">{getPaymentBadge(order.paymentStatus)}</td>
                    <td className="py-3.5 px-4">{getOrderStatusBadge(order.orderStatus || order.status)}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>

        {/* Top Products (1 Col) */}
        <div className="rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs p-6">
          <div className="flex items-center justify-between pb-4 border-b border-slate-100 dark:border-slate-800">
            <div>
              <h2 className="text-base font-bold text-slate-900 dark:text-white">
                Sản phẩm Bán chạy
              </h2>
              <p className="text-xs text-slate-400 mt-0.5">
                Top vợt & phụ kiện có doanh số cao nhất
              </p>
            </div>
            <button
              onClick={() => navigate('/products')}
              className="text-xs font-bold text-brand-600 dark:text-brand-400 hover:underline"
            >
              Kho hàng
            </button>
          </div>

          <div className="divide-y divide-slate-100 dark:divide-slate-800">
            {topProducts.map((p, idx) => (
              <div key={p.id} className="py-3.5 flex items-center gap-3">
                <span className="font-extrabold text-xs text-slate-400 w-4 text-center">
                  #{idx + 1}
                </span>
                <img
                  src={p.image}
                  alt={p.name}
                  className="w-11 h-11 rounded-xl object-cover border border-slate-200 dark:border-slate-800 shrink-0"
                />
                <div className="flex-1 min-w-0 text-left">
                  <h4 className="text-xs font-bold text-slate-900 dark:text-white truncate">
                    {p.name}
                  </h4>
                  <div className="flex items-center gap-2 mt-0.5 text-[11px] text-slate-400">
                    <span className="font-semibold text-brand-600 dark:text-brand-400">
                      {formatCurrency(p.price)}
                    </span>
                    <span>•</span>
                    <span>Đã bán: <strong className="text-slate-700 dark:text-slate-300">{p.salesCount}</strong></span>
                  </div>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
};
