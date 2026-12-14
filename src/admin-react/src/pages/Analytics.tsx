import React, { useState } from 'react';
import {
  TrendingUp, Download, Calendar, DollarSign, ShoppingBag,
  Package, Users, ArrowUpRight, BarChart3, PieChart as PieIcon
} from 'lucide-react';
import {
  ResponsiveContainer, AreaChart, Area, BarChart, Bar,
  XAxis, YAxis, Tooltip, Legend, PieChart, Pie, Cell
} from 'recharts';
import {
  mockAnalyticsSummary, revenueData7Days, revenueData30Days,
  revenueData90Days, categorySales, topProducts
} from '../data/mock/chartData';
import { formatCurrency, formatNumber } from '../lib/utils';
import { useUIStore } from '../store/useUIStore';

const PIE_COLORS = ['#059669', '#10b981', '#34d399', '#6ee7b7', '#0284c7', '#f59e0b'];

export default function Analytics() {
  const [timeRange, setTimeRange] = useState<'7' | '30' | '90'>('30');
  const { addToast } = useUIStore();

  const chartData =
    timeRange === '7'
      ? revenueData7Days
      : timeRange === '90'
      ? revenueData90Days
      : revenueData30Days;

  const totalPeriodRevenue = chartData.reduce((acc, cur) => acc + cur.revenue, 0);
  const totalPeriodOrders = chartData.reduce((acc, cur) => acc + cur.orders, 0);
  const aov = totalPeriodOrders > 0 ? Math.round(totalPeriodRevenue / totalPeriodOrders) : 0;

  const handleExport = () => {
    const csvContent =
      'data:text/csv;charset=utf-8,Ngày,Doanh Thu (VND),Số Đơn Hàng\n' +
      chartData.map((d) => `${d.date},${d.revenue},${d.orders}`).join('\n');
    const encodedUri = encodeURI(csvContent);
    const link = document.createElement('a');
    link.setAttribute('href', encodedUri);
    link.setAttribute('download', `badmintonshop_report_${timeRange}days.csv`);
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    addToast({
      type: 'success',
      title: 'Đã xuất file báo cáo',
      message: `Đã tạo file CSV báo cáo ${timeRange} ngày thành công`,
    });
  };

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h2 className="text-xl font-bold text-slate-900 dark:text-white">
            Báo cáo & Thống kê Doanh số
          </h2>
          <p className="text-xs text-slate-500 dark:text-slate-400">
            Dữ liệu tăng trưởng kinh doanh, tỷ trọng doanh thu và hiệu suất bán hàng thiết bị cầu lông
          </p>
        </div>

        <div className="flex items-center gap-2">
          {/* Time range selector */}
          <div className="inline-flex rounded-lg border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 p-1">
            <button
              onClick={() => setTimeRange('7')}
              className={`px-3 py-1 text-xs font-semibold rounded-md transition-colors ${
                timeRange === '7'
                  ? 'bg-brand-600 text-white'
                  : 'text-slate-600 dark:text-slate-400 hover:text-slate-900'
              }`}
            >
              7 Ngày
            </button>
            <button
              onClick={() => setTimeRange('30')}
              className={`px-3 py-1 text-xs font-semibold rounded-md transition-colors ${
                timeRange === '30'
                  ? 'bg-brand-600 text-white'
                  : 'text-slate-600 dark:text-slate-400 hover:text-slate-900'
              }`}
            >
              30 Ngày
            </button>
            <button
              onClick={() => setTimeRange('90')}
              className={`px-3 py-1 text-xs font-semibold rounded-md transition-colors ${
                timeRange === '90'
                  ? 'bg-brand-600 text-white'
                  : 'text-slate-600 dark:text-slate-400 hover:text-slate-900'
              }`}
            >
              3 Tháng
            </button>
          </div>

          <button
            onClick={handleExport}
            className="btn-secondary py-2 px-3 text-xs flex items-center gap-1.5"
          >
            <Download size={14} /> Xuất CSV
          </button>
        </div>
      </div>

      {/* KPI Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <div className="card p-4 border border-slate-200/80 dark:border-slate-800">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-slate-500 dark:text-slate-400">Doanh thu kỳ này</span>
            <div className="w-8 h-8 rounded-lg bg-emerald-100 dark:bg-emerald-950/40 text-emerald-600 flex items-center justify-center">
              <DollarSign size={16} />
            </div>
          </div>
          <div className="text-xl font-bold text-slate-900 dark:text-white mt-2 truncate">
            {formatCurrency(totalPeriodRevenue)}
          </div>
          <p className="text-[11px] text-emerald-600 mt-1 flex items-center gap-1">
            <TrendingUp size={12} /> +18.4% tăng trưởng
          </p>
        </div>

        <div className="card p-4 border border-slate-200/80 dark:border-slate-800">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-slate-500 dark:text-slate-400">Đơn hàng kỳ này</span>
            <div className="w-8 h-8 rounded-lg bg-blue-100 dark:bg-blue-950/40 text-blue-600 flex items-center justify-center">
              <ShoppingBag size={16} />
            </div>
          </div>
          <div className="text-2xl font-bold text-slate-900 dark:text-white mt-2">
            {formatNumber(totalPeriodOrders)} đơn
          </div>
          <p className="text-[11px] text-blue-600 mt-1 flex items-center gap-1">
            <TrendingUp size={12} /> +12.1% so với kỳ trước
          </p>
        </div>

        <div className="card p-4 border border-slate-200/80 dark:border-slate-800">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-slate-500 dark:text-slate-400">Giá trị đơn TB (AOV)</span>
            <div className="w-8 h-8 rounded-lg bg-purple-100 dark:bg-purple-950/40 text-purple-600 flex items-center justify-center">
              <BarChart3 size={16} />
            </div>
          </div>
          <div className="text-xl font-bold text-slate-900 dark:text-white mt-2 truncate">
            {formatCurrency(aov)}
          </div>
          <p className="text-[11px] text-purple-600 mt-1">Trung bình mỗi đơn đặt</p>
        </div>

        <div className="card p-4 border border-slate-200/80 dark:border-slate-800">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-slate-500 dark:text-slate-400">Tỷ lệ hoàn tất</span>
            <div className="w-8 h-8 rounded-lg bg-amber-100 dark:bg-amber-950/40 text-amber-600 flex items-center justify-center">
              <PieIcon size={16} />
            </div>
          </div>
          <div className="text-2xl font-bold text-slate-900 dark:text-white mt-2">
            94.8%
          </div>
          <p className="text-[11px] text-emerald-600 mt-1">Đơn giao thành công</p>
        </div>
      </div>

      {/* Main Revenue Chart */}
      <div className="card p-6">
        <div className="flex items-center justify-between mb-4">
          <div>
            <h3 className="text-base font-semibold text-slate-900 dark:text-white">
              Xu hướng Doanh thu & Lượng đơn đặt hàng
            </h3>
            <p className="text-xs text-slate-500 dark:text-slate-400">
              Tổng hợp theo khoảng thời gian ({timeRange} ngày)
            </p>
          </div>
        </div>
        <div className="h-80 w-full">
          <ResponsiveContainer width="100%" height="100%">
            <AreaChart data={chartData} margin={{ top: 10, right: 10, left: 0, bottom: 0 }}>
              <defs>
                <linearGradient id="colorRevFull" x1="0" y1="0" x2="0" y2="1">
                  <stop offset="5%" stopColor="#059669" stopOpacity={0.4} />
                  <stop offset="95%" stopColor="#059669" stopOpacity={0} />
                </linearGradient>
              </defs>
              <XAxis
                dataKey="date"
                stroke="#94a3b8"
                fontSize={11}
                tickLine={false}
                tickFormatter={(val) => {
                  const parts = val.split('-');
                  return `${parts[2]}/${parts[1]}`;
                }}
              />
              <YAxis
                stroke="#94a3b8"
                fontSize={11}
                tickLine={false}
                tickFormatter={(val) => `${(val / 1000000).toFixed(0)}Tr`}
              />
              <Tooltip
                formatter={(val: any, name: any) => [
                  name === 'revenue' ? formatCurrency(Number(val)) : `${val} đơn`,
                  name === 'revenue' ? 'Doanh thu' : 'Số đơn',
                ]}
                labelFormatter={(lbl) => `Ngày ${lbl}`}
                contentStyle={{
                  backgroundColor: 'rgba(15, 23, 42, 0.95)',
                  borderRadius: '8px',
                  color: '#fff',
                  border: 'none',
                  fontSize: '12px',
                }}
              />
              <Area
                type="monotone"
                dataKey="revenue"
                name="revenue"
                stroke="#059669"
                strokeWidth={2.5}
                fillOpacity={1}
                fill="url(#colorRevFull)"
              />
            </AreaChart>
          </ResponsiveContainer>
        </div>
      </div>

      {/* Row 2: Category Breakdown & Top Products */}
      <div className="grid grid-cols-1 lg:grid-cols-2 gap-6">
        {/* Category Breakdown Bar */}
        <div className="card p-6">
          <h3 className="text-base font-semibold text-slate-900 dark:text-white mb-1">
            Doanh số theo danh mục thiết bị
          </h3>
          <p className="text-xs text-slate-500 dark:text-slate-400 mb-4">
            So sánh doanh thu giữa các nhóm sản phẩm
          </p>
          <div className="h-64 w-full">
            <ResponsiveContainer width="100%" height="100%">
              <BarChart data={categorySales} layout="vertical" margin={{ top: 5, right: 20, left: 30, bottom: 5 }}>
                <XAxis
                  type="number"
                  stroke="#94a3b8"
                  fontSize={10}
                  tickFormatter={(val) => `${(val / 1000000).toFixed(0)}Tr`}
                />
                <YAxis
                  type="category"
                  dataKey="category"
                  stroke="#94a3b8"
                  fontSize={11}
                  tickLine={false}
                />
                <Tooltip
                  formatter={(val: any) => [formatCurrency(Number(val)), 'Doanh số']}
                  contentStyle={{
                    backgroundColor: 'rgba(15, 23, 42, 0.95)',
                    borderRadius: '8px',
                    color: '#fff',
                    border: 'none',
                    fontSize: '12px',
                  }}
                />
                <Bar dataKey="revenue" fill="#10b981" radius={[0, 6, 6, 0]} />
              </BarChart>
            </ResponsiveContainer>
          </div>
        </div>

        {/* Top Performing Products */}
        <div className="card p-6">
          <h3 className="text-base font-semibold text-slate-900 dark:text-white mb-1">
            Top 5 sản phẩm sinh lời cao nhất
          </h3>
          <p className="text-xs text-slate-500 dark:text-slate-400 mb-4">
            Dẫn đầu về doanh thu đóng góp cho shop
          </p>
          <div className="space-y-3">
            {topProducts.map((p, i) => (
              <div
                key={p.id}
                className="flex items-center justify-between p-3 rounded-xl bg-slate-50 dark:bg-slate-800/40 hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors"
              >
                <div className="flex items-center gap-3">
                  <span className="w-5 text-center text-xs font-bold text-slate-400">
                    #{i + 1}
                  </span>
                  <div className="w-8 h-8 rounded-lg bg-emerald-100 dark:bg-emerald-950/40 text-brand-600 flex items-center justify-center font-bold text-xs flex-shrink-0">
                    🏸
                  </div>
                  <div>
                    <p className="text-xs font-semibold text-slate-900 dark:text-white">
                      {p.name}
                    </p>
                    <p className="text-[11px] text-slate-400">
                      Đã bán {p.sales} chiếc
                    </p>
                  </div>
                </div>
                <div className="text-right">
                  <p className="text-xs font-bold text-slate-900 dark:text-white">
                    {formatCurrency(p.revenue)}
                  </p>
                </div>
              </div>
            ))}
          </div>
        </div>
      </div>
    </div>
  );
}
