import React, { useState, useEffect, useMemo } from 'react';
import {
  Search, Eye, CheckCircle2, Clock, Truck, XCircle, AlertTriangle,
  FileText, CreditCard, MapPin, Phone, User, Calendar, RefreshCw, Filter
} from 'lucide-react';
import { useOrderStore } from '../store';
import { useUIStore } from '../store/useUIStore';
import type { Order, OrderStatus } from '../types/order';
import { ORDER_STATUSES } from '../types/order';
import { formatCurrency, formatDateTime } from '../lib/utils';
import { Modal, Badge, Pagination } from '../components/common';

const STATUS_CONFIG: Record<
  OrderStatus,
  { label: string; variant: 'green' | 'yellow' | 'blue' | 'red' | 'orange'; icon: any }
> = {
  'Chờ xác nhận': { label: 'Chờ xác nhận', variant: 'orange', icon: Clock },
  'Đang xử lý': { label: 'Đang xử lý', variant: 'yellow', icon: AlertTriangle },
  'Đang giao hàng': { label: 'Đang giao hàng', variant: 'blue', icon: Truck },
  'Hoàn thành': { label: 'Hoàn thành', variant: 'green', icon: CheckCircle2 },
  'Đã hủy': { label: 'Đã hủy', variant: 'red', icon: XCircle },
};

const ITEMS_PER_PAGE = 8;

export default function Orders() {
  const { orders, loading, fetchOrders, updateOrderStatus } = useOrderStore();
  const { addToast } = useUIStore();

  const [activeTab, setActiveTab] = useState<string>('all');
  const [search, setSearch] = useState('');
  const [currentPage, setCurrentPage] = useState(1);
  const [selectedOrder, setSelectedOrder] = useState<Order | null>(null);

  useEffect(() => {
    fetchOrders();
  }, [fetchOrders]);

  const handleStatusChange = async (orderId: number, newStatus: OrderStatus) => {
    try {
      await updateOrderStatus(orderId, newStatus);
      addToast({
        type: 'success',
        title: 'Cập nhật thành công',
        message: `Đơn hàng #${orders.find(o => o.id === orderId)?.code} đã chuyển sang "${newStatus}"`,
      });
      if (selectedOrder && selectedOrder.id === orderId) {
        setSelectedOrder({ ...selectedOrder, status: newStatus });
      }
    } catch (err: any) {
      addToast({ type: 'error', title: 'Lỗi', message: 'Không thể cập nhật trạng thái đơn' });
    }
  };

  const filteredOrders = useMemo(() => {
    return orders.filter((o) => {
      const matchTab = activeTab === 'all' || o.status === activeTab;
      const matchSearch =
        o.code.toLowerCase().includes(search.toLowerCase()) ||
        o.customerName.toLowerCase().includes(search.toLowerCase()) ||
        o.customerPhone.includes(search) ||
        o.customerEmail.toLowerCase().includes(search.toLowerCase());
      return matchTab && matchSearch;
    });
  }, [orders, activeTab, search]);

  const totalPages = Math.ceil(filteredOrders.length / ITEMS_PER_PAGE);
  const paginatedOrders = useMemo(() => {
    const start = (currentPage - 1) * ITEMS_PER_PAGE;
    return filteredOrders.slice(start, start + ITEMS_PER_PAGE);
  }, [filteredOrders, currentPage]);

  // Tab counts
  const tabCounts = useMemo(() => {
    const counts: Record<string, number> = { all: orders.length };
    ORDER_STATUSES.forEach((st) => {
      counts[st] = orders.filter((o) => o.status === st).length;
    });
    return counts;
  }, [orders]);

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h2 className="text-xl font-bold text-slate-900 dark:text-white">
            Quản lý Đơn hàng
          </h2>
          <p className="text-xs text-slate-500 dark:text-slate-400">
            Theo dõi, xử lý và cập nhật tiến độ giao nhận đơn hàng khách hàng
          </p>
        </div>
        <button
          onClick={() => fetchOrders()}
          className="btn-secondary py-2 px-3 text-xs self-start sm:self-auto"
        >
          <RefreshCw size={14} className={loading ? 'animate-spin' : ''} /> Làm mới
        </button>
      </div>

      {/* Status Filter Tabs */}
      <div className="flex flex-wrap gap-2 border-b border-slate-200 dark:border-slate-800 pb-3">
        <button
          onClick={() => { setActiveTab('all'); setCurrentPage(1); }}
          className={`px-3 py-1.5 rounded-lg text-xs font-semibold transition-all ${
            activeTab === 'all'
              ? 'bg-brand-600 text-white shadow-soft'
              : 'bg-white dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-100'
          }`}
        >
          Tất cả ({tabCounts.all})
        </button>
        {ORDER_STATUSES.map((st) => {
          const cfg = STATUS_CONFIG[st];
          return (
            <button
              key={st}
              onClick={() => { setActiveTab(st); setCurrentPage(1); }}
              className={`px-3 py-1.5 rounded-lg text-xs font-semibold transition-all flex items-center gap-1.5 ${
                activeTab === st
                  ? 'bg-brand-600 text-white shadow-soft'
                  : 'bg-white dark:bg-slate-800 text-slate-600 dark:text-slate-300 hover:bg-slate-100'
              }`}
            >
              <span>{cfg.label}</span>
              <span className={`text-[10px] px-1.5 py-0.2 rounded-full ${
                activeTab === st ? 'bg-white/20 text-white' : 'bg-slate-100 dark:bg-slate-700 text-slate-500'
              }`}>
                {tabCounts[st] || 0}
              </span>
            </button>
          );
        })}
      </div>

      {/* Search Input */}
      <div className="card p-4">
        <div className="relative max-w-md">
          <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={16} />
          <input
            type="text"
            value={search}
            onChange={(e) => { setSearch(e.target.value); setCurrentPage(1); }}
            placeholder="Tìm theo mã đơn (DH...), khách hàng, SĐT..."
            className="input pl-9 text-xs"
          />
        </div>
      </div>

      {/* Orders Table */}
      <div className="card overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs">
            <thead className="bg-slate-50 dark:bg-slate-800/60 text-slate-500 uppercase tracking-wider font-semibold border-b border-slate-200 dark:border-slate-800">
              <tr>
                <th className="py-3 px-4">Mã đơn</th>
                <th className="py-3 px-4">Khách hàng</th>
                <th className="py-3 px-4">Sản phẩm</th>
                <th className="py-3 px-4">Tổng tiền</th>
                <th className="py-3 px-4">Thanh toán</th>
                <th className="py-3 px-4">Trạng thái</th>
                <th className="py-3 px-4">Ngày tạo</th>
                <th className="py-3 px-4 text-right">Chi tiết</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100 dark:divide-slate-800">
              {paginatedOrders.length === 0 ? (
                <tr>
                  <td colSpan={8} className="py-12 text-center text-slate-400">
                    Không tìm thấy đơn hàng nào
                  </td>
                </tr>
              ) : (
                paginatedOrders.map((o) => {
                  const cfg = STATUS_CONFIG[o.status] || { label: o.status, variant: 'gray' };
                  return (
                    <tr
                      key={o.id}
                      className="hover:bg-slate-50/70 dark:hover:bg-slate-800/30 transition-colors"
                    >
                      <td className="py-3 px-4 font-bold text-brand-600 dark:text-brand-400">
                        {o.code}
                      </td>
                      <td className="py-3 px-4">
                        <div className="font-semibold text-slate-900 dark:text-white">
                          {o.customerName}
                        </div>
                        <div className="text-[11px] text-slate-400">
                          {o.customerPhone}
                        </div>
                      </td>
                      <td className="py-3 px-4">
                        <span className="text-slate-700 dark:text-slate-300 font-medium">
                          {o.items[0]?.productName}
                        </span>
                        {o.items.length > 1 && (
                          <span className="text-[10px] text-slate-400 ml-1">
                            +{o.items.length - 1} món khác
                          </span>
                        )}
                      </td>
                      <td className="py-3 px-4 font-bold text-slate-900 dark:text-white">
                        {formatCurrency(o.total)}
                      </td>
                      <td className="py-3 px-4">
                        <div className="font-medium text-slate-700 dark:text-slate-300">
                          {o.paymentMethod}
                        </div>
                        <div className="text-[10px]">
                          <span className={o.paymentStatus === 'Đã thanh toán' ? 'text-emerald-600 font-semibold' : 'text-amber-600'}>
                            {o.paymentStatus}
                          </span>
                        </div>
                      </td>
                      <td className="py-3 px-4">
                        <select
                          value={o.status}
                          onChange={(e) => handleStatusChange(o.id, e.target.value as OrderStatus)}
                          className="input py-1 px-2 text-[11px] font-semibold bg-slate-50 dark:bg-slate-800 border-slate-300 dark:border-slate-700 rounded-lg cursor-pointer"
                        >
                          {ORDER_STATUSES.map((st) => (
                            <option key={st} value={st}>{st}</option>
                          ))}
                        </select>
                      </td>
                      <td className="py-3 px-4 text-slate-400 text-[11px]">
                        {formatDateTime(o.createdAt)}
                      </td>
                      <td className="py-3 px-4 text-right">
                        <button
                          onClick={() => setSelectedOrder(o)}
                          className="btn-ghost p-1.5 text-brand-600 hover:text-brand-700 dark:text-brand-400"
                          title="Xem chi tiết đơn hàng"
                        >
                          <Eye size={16} />
                        </button>
                      </td>
                    </tr>
                  );
                })
              )}
            </tbody>
          </table>
        </div>

        {/* Pagination */}
        <div className="px-4 py-2 border-t border-slate-200 dark:border-slate-800 flex items-center justify-between">
          <span className="text-xs text-slate-500">
            Hiển thị {paginatedOrders.length} trên {filteredOrders.length} đơn hàng
          </span>
          <Pagination
            page={currentPage}
            totalPages={totalPages}
            onPageChange={(p) => setCurrentPage(p)}
          />
        </div>
      </div>

      {/* Order Detail Modal */}
      <Modal
        open={selectedOrder !== null}
        title={selectedOrder ? `Hóa đơn: ${selectedOrder.code}` : ''}
        onClose={() => setSelectedOrder(null)}
        size="lg"
      >
        {selectedOrder && (
          <div className="space-y-4 text-xs">
            {/* Status & Date Bar */}
            <div className="flex items-center justify-between p-3 rounded-xl bg-slate-50 dark:bg-slate-800/60 border border-slate-200 dark:border-slate-700">
              <div className="flex items-center gap-2">
                <Badge variant={STATUS_CONFIG[selectedOrder.status]?.variant || 'gray'}>
                  {selectedOrder.status}
                </Badge>
                <span className="text-slate-400">•</span>
                <span className="text-slate-500">Đặt lúc: {formatDateTime(selectedOrder.createdAt)}</span>
              </div>
              <div className="text-right">
                <span className="text-slate-400 text-[11px]">Cập nhật: {formatDateTime(selectedOrder.updatedAt)}</span>
              </div>
            </div>

            {/* Customer & Shipping info */}
            <div className="grid grid-cols-1 md:grid-cols-2 gap-3">
              <div className="p-3 border border-slate-100 dark:border-slate-800 rounded-xl space-y-1.5">
                <h4 className="font-bold text-slate-900 dark:text-white flex items-center gap-1.5">
                  <User size={14} className="text-brand-600" /> Thông tin khách hàng
                </h4>
                <p className="text-slate-700 dark:text-slate-300 font-semibold">{selectedOrder.customerName}</p>
                <p className="text-slate-500">SĐT: {selectedOrder.customerPhone}</p>
                <p className="text-slate-500">Email: {selectedOrder.customerEmail}</p>
              </div>

              <div className="p-3 border border-slate-100 dark:border-slate-800 rounded-xl space-y-1.5">
                <h4 className="font-bold text-slate-900 dark:text-white flex items-center gap-1.5">
                  <MapPin size={14} className="text-brand-600" /> Địa chỉ giao nhận
                </h4>
                <p className="text-slate-700 dark:text-slate-300">{selectedOrder.shippingAddress}</p>
                <p className="text-slate-500">
                  PTTT: <span className="font-semibold text-slate-700 dark:text-slate-200">{selectedOrder.paymentMethod}</span> ({selectedOrder.paymentStatus})
                </p>
                {selectedOrder.note && (
                  <p className="text-amber-600 text-[11px]">Ghi chú: {selectedOrder.note}</p>
                )}
              </div>
            </div>

            {/* Order Items */}
            <div>
              <h4 className="font-bold text-slate-900 dark:text-white mb-2">
                Chi tiết sản phẩm đặt ({selectedOrder.items.length} mặt hàng)
              </h4>
              <div className="border border-slate-100 dark:border-slate-800 rounded-xl overflow-hidden divide-y divide-slate-100 dark:divide-slate-800">
                {selectedOrder.items.map((item) => (
                  <div key={item.id} className="p-3 flex items-center justify-between gap-3">
                    <div className="flex items-center gap-3">
                      <div className="w-9 h-9 rounded-lg bg-emerald-50 dark:bg-emerald-950/30 text-brand-600 flex items-center justify-center font-bold text-xs flex-shrink-0">
                        🏸
                      </div>
                      <div>
                        <p className="font-semibold text-slate-900 dark:text-white">
                          {item.productName}
                        </p>
                        <p className="text-[11px] text-slate-400">
                          {formatCurrency(item.unitPrice)} &times; {item.quantity}
                        </p>
                      </div>
                    </div>
                    <div className="font-bold text-slate-900 dark:text-white">
                      {formatCurrency(item.subtotal)}
                    </div>
                  </div>
                ))}
              </div>
            </div>

            {/* Price Breakdown */}
            <div className="p-3 bg-slate-50 dark:bg-slate-800/40 rounded-xl space-y-1.5">
              <div className="flex justify-between text-slate-500">
                <span>Tạm tính hàng:</span>
                <span>{formatCurrency(selectedOrder.subtotal)}</span>
              </div>
              {selectedOrder.discount > 0 && (
                <div className="flex justify-between text-emerald-600">
                  <span>Khuyến mãi {selectedOrder.couponCode ? `(${selectedOrder.couponCode})` : ''}:</span>
                  <span>-{formatCurrency(selectedOrder.discount)}</span>
                </div>
              )}
              <div className="flex justify-between text-slate-500">
                <span>Phí vận chuyển:</span>
                <span>{selectedOrder.shippingFee === 0 ? 'Miễn phí' : formatCurrency(selectedOrder.shippingFee)}</span>
              </div>
              <div className="flex justify-between text-sm font-extrabold text-brand-600 dark:text-brand-400 pt-1.5 border-t border-slate-200 dark:border-slate-700">
                <span>Tổng thanh toán:</span>
                <span>{formatCurrency(selectedOrder.total)}</span>
              </div>
            </div>

            {/* Modal actions */}
            <div className="flex items-center justify-between pt-2">
              <div className="flex items-center gap-2">
                <span className="text-slate-500">Trạng thái:</span>
                <select
                  value={selectedOrder.status}
                  onChange={(e) => handleStatusChange(selectedOrder.id, e.target.value as OrderStatus)}
                  className="input py-1 px-2 text-xs font-semibold"
                >
                  {ORDER_STATUSES.map((st) => (
                    <option key={st} value={st}>{st}</option>
                  ))}
                </select>
              </div>
              <button
                onClick={() => setSelectedOrder(null)}
                className="btn-secondary text-xs"
              >
                Đóng
              </button>
            </div>
          </div>
        )}
      </Modal>
    </div>
  );
}
