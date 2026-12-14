import React, { useState, useMemo } from 'react';
import { useStore, Order, OrderItem } from '@/store/useStore';
import { formatCurrency, formatDate } from '@/lib/utils';
import { Badge } from '@/components/common/Badge';
import { Modal } from '@/components/common/Modal';
import { Pagination } from '@/components/common/Pagination';
import {
  Search,
  Filter,
  Eye,
  CheckCircle2,
  Clock,
  Truck,
  XCircle,
  Download,
  Printer,
  ChevronDown,
  User,
  Phone,
  MapPin,
  CreditCard,
  Package,
} from 'lucide-react';

export const Orders: React.FC = () => {
  const { orders, updateOrderStatus, addToast } = useStore();

  const [searchTerm, setSearchTerm] = useState('');
  const [selectedStatus, setSelectedStatus] = useState<string>('all');
  const [selectedPaymentStatus, setSelectedPaymentStatus] = useState<string>('all');
  const [selectedPaymentMethod, setSelectedPaymentMethod] = useState<string>('all');
  const [currentPage, setCurrentPage] = useState(1);
  const itemsPerPage = 8;

  // Order Details Modal
  const [selectedOrder, setSelectedOrder] = useState<Order | null>(null);
  const [isDetailModalOpen, setIsDetailModalOpen] = useState(false);

  // Filtered orders
  const filteredOrders = useMemo(() => {
    return orders.filter((order) => {
      const phone = order.phone || order.customerPhone || '';
      const status = order.status || order.orderStatus || 'pending';
      const matchesSearch =
        order.id.toLowerCase().includes(searchTerm.toLowerCase()) ||
        order.customerName.toLowerCase().includes(searchTerm.toLowerCase()) ||
        phone.includes(searchTerm);
      const matchesStatus =
        selectedStatus === 'all' || status === selectedStatus;
      const matchesPayment =
        selectedPaymentStatus === 'all' || order.paymentStatus === selectedPaymentStatus;
      const matchesMethod =
        selectedPaymentMethod === 'all' || order.paymentMethod === selectedPaymentMethod;
      return matchesSearch && matchesStatus && matchesPayment && matchesMethod;
    });
  }, [orders, searchTerm, selectedStatus, selectedPaymentStatus, selectedPaymentMethod]);

  // Paginated orders
  const totalPages = Math.ceil(filteredOrders.length / itemsPerPage);
  const paginatedOrders = useMemo(() => {
    const start = (currentPage - 1) * itemsPerPage;
    return filteredOrders.slice(start, start + itemsPerPage);
  }, [filteredOrders, currentPage]);

  const handleOpenDetail = (order: Order) => {
    setSelectedOrder(order);
    setIsDetailModalOpen(true);
  };

  const handleStatusChange = (orderId: string, newStatus: any) => {
    updateOrderStatus(orderId, newStatus);
    if (selectedOrder && selectedOrder.id === orderId) {
      setSelectedOrder({ ...selectedOrder, status: newStatus, orderStatus: newStatus });
    }
    addToast('Cập nhật trạng thái', `Đơn hàng #${orderId} chuyển sang "${getStatusText(newStatus)}"`, 'success');
  };

  const getStatusText = (status: any) => {
    switch (status) {
      case 'pending': return 'Chờ xử lý';
      case 'confirmed': return 'Đã xác nhận';
      case 'shipping': return 'Đang giao hàng';
      case 'completed': return 'Đã hoàn thành';
      case 'cancelled': return 'Đã hủy đơn';
      default: return status;
    }
  };

  const getStatusBadge = (status: any) => {
    switch (status) {
      case 'pending':
        return <Badge variant="warning" dot>Chờ xử lý</Badge>;
      case 'confirmed':
        return <Badge variant="info" dot>Đã xác nhận</Badge>;
      case 'shipping':
        return <Badge variant="brand" dot>Đang giao</Badge>;
      case 'completed':
        return <Badge variant="success" dot>Hoàn thành</Badge>;
      case 'cancelled':
        return <Badge variant="danger" dot>Đã hủy</Badge>;
      default:
        return <Badge variant="neutral">{status}</Badge>;
    }
  };

  const getPaymentStatusBadge = (status: any) => {
    switch (status) {
      case 'paid':
        return <Badge variant="success">Đã thanh toán</Badge>;
      case 'unpaid':
        return <Badge variant="warning">Chưa thanh toán</Badge>;
      case 'refunded':
        return <Badge variant="danger">Đã hoàn tiền</Badge>;
      default:
        return <Badge variant="neutral">{status}</Badge>;
    }
  };

  // Quick Stats
  const stats = useMemo(() => {
    const total = orders.length;
    const pending = orders.filter((o) => (o.status || o.orderStatus) === 'pending').length;
    const shipping = orders.filter((o) => (o.status || o.orderStatus) === 'shipping').length;
    const completed = orders.filter((o) => (o.status || o.orderStatus) === 'completed').length;
    const totalRevenue = orders
      .filter((o) => o.paymentStatus === 'paid')
      .reduce((sum, o) => sum + o.totalAmount, 0);

    return { total, pending, shipping, completed, totalRevenue };
  }, [orders]);

  const exportCSV = () => {
    const headers = ['Mã Đơn', 'Khách Hàng', 'Điện Thoại', 'Tổng Tiền', 'Thanh Toán', 'Trạng Thái', 'Ngày Tạo'];
    const rows = filteredOrders.map((o) => [
      o.id,
      `"${o.customerName}"`,
      o.phone || o.customerPhone || '',
      o.totalAmount,
      o.paymentStatus,
      o.status || o.orderStatus || 'pending',
      o.createdAt,
    ]);
    const csvContent =
      'data:text/csv;charset=utf-8,\uFEFF' +
      [headers.join(','), ...rows.map((e) => e.join(','))].join('\n');
    const encodedUri = encodeURI(csvContent);
    const link = document.createElement('a');
    link.setAttribute('href', encodedUri);
    link.setAttribute('download', `danh_sach_don_hang.csv`);
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
    addToast('Xuất tệp thành công', 'File CSV đơn hàng đã được tải về.', 'success');
  };

  const handlePrintInvoice = () => {
    window.print();
  };

  return (
    <div className="space-y-6 animate-in fade-in duration-300">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <h1 className="text-2xl font-extrabold text-slate-900 dark:text-white tracking-tight">
            Quản lý Đơn Hàng
          </h1>
          <p className="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-1">
            Theo dõi, xử lý và cập nhật tiến độ giao vận cho các đơn hàng thể thao
          </p>
        </div>

        <div className="flex items-center gap-2.5">
          <button
            onClick={exportCSV}
            className="inline-flex items-center gap-2 px-3.5 py-2 rounded-card text-xs font-semibold bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 text-slate-700 dark:text-slate-300 hover:bg-slate-50 dark:hover:bg-slate-800 transition-colors shadow-xs"
          >
            <Download className="w-4 h-4 text-slate-500" />
            <span>Xuất danh sách</span>
          </button>
        </div>
      </div>

      {/* Mini Stats Bar */}
      <div className="grid grid-cols-2 sm:grid-cols-4 gap-3 sm:gap-4">
        <div className="p-4 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
          <div className="text-xs text-slate-400 font-medium">Tổng đơn hàng</div>
          <div className="text-xl font-extrabold text-slate-900 dark:text-white mt-1">
            {stats.total}
          </div>
        </div>
        <div className="p-4 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
          <div className="text-xs text-amber-600 font-medium">Chờ xác nhận</div>
          <div className="text-xl font-extrabold text-amber-600 mt-1">
            {stats.pending}
          </div>
        </div>
        <div className="p-4 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
          <div className="text-xs text-blue-600 font-medium">Đang giao hàng</div>
          <div className="text-xl font-extrabold text-blue-600 mt-1">
            {stats.shipping}
          </div>
        </div>
        <div className="p-4 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
          <div className="text-xs text-emerald-600 font-medium">Đã giao thành công</div>
          <div className="text-xl font-extrabold text-emerald-600 mt-1">
            {stats.completed}
          </div>
        </div>
      </div>

      {/* Control bar */}
      <div className="p-4 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
        <div className="flex flex-col md:flex-row md:items-center justify-between gap-3">
          <div className="relative flex-1 max-w-md">
            <Search className="w-4 h-4 absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" />
            <input
              type="text"
              placeholder="Tìm theo mã đơn, tên khách, số điện thoại..."
              value={searchTerm}
              onChange={(e) => {
                setSearchTerm(e.target.value);
                setCurrentPage(1);
              }}
              className="w-full py-2 pl-9 pr-3 rounded-card text-xs sm:text-sm bg-slate-50 dark:bg-slate-800/60 border border-slate-200 dark:border-slate-700 outline-none focus:border-brand-500 text-slate-900 dark:text-white"
            />
          </div>

          <div className="flex items-center gap-2.5 flex-wrap">
            <select
              value={selectedStatus}
              onChange={(e) => {
                setSelectedStatus(e.target.value);
                setCurrentPage(1);
              }}
              className="py-2 px-3 rounded-card text-xs font-medium bg-slate-50 dark:bg-slate-800/60 border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-300 outline-none focus:border-brand-500"
            >
              <option value="all">Tất cả tiến độ</option>
              <option value="pending">Chờ xử lý</option>
              <option value="confirmed">Đã xác nhận</option>
              <option value="shipping">Đang giao</option>
              <option value="completed">Hoàn thành</option>
              <option value="cancelled">Đã hủy</option>
            </select>

            <select
              value={selectedPaymentStatus}
              onChange={(e) => {
                setSelectedPaymentStatus(e.target.value);
                setCurrentPage(1);
              }}
              className="py-2 px-3 rounded-card text-xs font-medium bg-slate-50 dark:bg-slate-800/60 border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-300 outline-none focus:border-brand-500"
            >
              <option value="all">Tất cả thanh toán</option>
              <option value="paid">Đã thanh toán</option>
              <option value="unpaid">Chưa thanh toán</option>
              <option value="refunded">Đã hoàn tiền</option>
            </select>

            <select
              value={selectedPaymentMethod}
              onChange={(e) => {
                setSelectedPaymentMethod(e.target.value);
                setCurrentPage(1);
              }}
              className="py-2 px-3 rounded-card text-xs font-medium bg-slate-50 dark:bg-slate-800/60 border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-300 outline-none focus:border-brand-500"
            >
              <option value="all">Tất cả hình thức</option>
              <option value="VietQR">VietQR Pro</option>
              <option value="COD">Tiền mặt COD</option>
              <option value="MoMo">Ví MoMo</option>
              <option value="Credit Card">Thẻ Visa/Master</option>
            </select>
          </div>
        </div>
      </div>

      {/* Orders Table */}
      <div className="rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs">
            <thead className="bg-slate-50 dark:bg-slate-800/60 text-slate-500 dark:text-slate-400 font-bold uppercase tracking-wider border-b border-slate-100 dark:border-slate-800">
              <tr>
                <th className="py-3 px-4">Mã đơn</th>
                <th className="py-3 px-4">Khách hàng</th>
                <th className="py-3 px-4">Thời gian</th>
                <th className="py-3 px-4">Số lượng</th>
                <th className="py-3 px-4">Tổng tiền</th>
                <th className="py-3 px-4">Phương thức</th>
                <th className="py-3 px-4">Thanh toán</th>
                <th className="py-3 px-4">Trạng thái</th>
                <th className="py-3 px-4 text-right">Chi tiết</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100 dark:divide-slate-800">
              {paginatedOrders.map((order) => (
                <tr
                  key={order.id}
                  className="hover:bg-slate-50/70 dark:hover:bg-slate-800/40 transition-colors"
                >
                  <td className="py-3.5 px-4 font-mono font-bold text-brand-600 dark:text-brand-400">
                    #{order.id}
                  </td>
                  <td className="py-3.5 px-4">
                    <div className="font-semibold text-slate-900 dark:text-white">
                      {order.customerName}
                    </div>
                    <div className="text-[11px] text-slate-400">{order.phone || order.customerPhone}</div>
                  </td>
                  <td className="py-3.5 px-4 text-slate-500 dark:text-slate-400">
                    {formatDate(order.createdAt)}
                  </td>
                  <td className="py-3.5 px-4 text-slate-600 dark:text-slate-300">
                    <span className="font-semibold">{order.items.reduce((s, i) => s + i.quantity, 0)}</span> món
                  </td>
                  <td className="py-3.5 px-4 font-extrabold text-slate-900 dark:text-white">
                    {formatCurrency(order.totalAmount)}
                  </td>
                  <td className="py-3.5 px-4 font-medium text-slate-600 dark:text-slate-400">
                    {order.paymentMethod}
                  </td>
                  <td className="py-3.5 px-4">
                    {getPaymentStatusBadge(order.paymentStatus)}
                  </td>
                  <td className="py-3.5 px-4">
                    {getStatusBadge(order.status || order.orderStatus || 'pending')}
                  </td>
                  <td className="py-3.5 px-4 text-right">
                    <button
                      onClick={() => handleOpenDetail(order)}
                      className="inline-flex items-center gap-1.5 px-2.5 py-1.5 rounded-lg text-brand-600 hover:text-brand-700 bg-brand-50 hover:bg-brand-100 dark:bg-brand-950/40 dark:hover:bg-brand-900/60 font-semibold transition-colors"
                    >
                      <Eye className="w-3.5 h-3.5" />
                      <span>Xem</span>
                    </button>
                  </td>
                </tr>
              ))}

              {paginatedOrders.length === 0 && (
                <tr>
                  <td colSpan={9} className="py-12 text-center text-slate-400">
                    Không tìm thấy đơn hàng nào phù hợp với bộ lọc hiện tại.
                  </td>
                </tr>
              )}
            </tbody>
          </table>
        </div>

        {/* Pagination */}
        <Pagination
          currentPage={currentPage}
          totalPages={totalPages}
          onPageChange={setCurrentPage}
          totalItems={filteredOrders.length}
          itemsPerPage={itemsPerPage}
        />
      </div>

      {/* Order Detail Modal */}
      {selectedOrder && (
        <Modal
          isOpen={isDetailModalOpen}
          onClose={() => setIsDetailModalOpen(false)}
          title={`Chi Tiết Đơn Hàng #${selectedOrder.id}`}
          description={`Ngày tạo: ${formatDate(selectedOrder.createdAt)}`}
          maxWidth="2xl"
          footer={
            <>
              <button
                type="button"
                onClick={handlePrintInvoice}
                className="inline-flex items-center gap-1.5 px-4 py-2 text-xs font-semibold text-slate-700 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 rounded-lg transition-colors border border-slate-200 dark:border-slate-700"
              >
                <Printer className="w-4 h-4 text-slate-500" />
                <span>In hóa đơn</span>
              </button>
              <button
                type="button"
                onClick={() => setIsDetailModalOpen(false)}
                className="px-4 py-2 text-xs font-semibold bg-brand-600 hover:bg-brand-700 text-white rounded-lg shadow-sm transition-colors"
              >
                Đóng
              </button>
            </>
          }
        >
          <div className="space-y-5 text-xs">
            {/* Quick Status Bar */}
            <div className="p-3.5 rounded-xl bg-slate-50 dark:bg-slate-800/60 border border-slate-200/80 dark:border-slate-700/80 flex flex-col sm:flex-row sm:items-center justify-between gap-3">
              <div>
                <div className="text-[11px] text-slate-400">Tiến độ hiện tại</div>
                <div className="mt-1">{getStatusBadge(selectedOrder.status)}</div>
              </div>

              {/* Status Changer */}
              <div className="flex items-center gap-2">
                <span className="text-slate-500 dark:text-slate-400 font-medium">Đổi trạng thái:</span>
                <select
                  value={selectedOrder.status}
                  onChange={(e) => handleStatusChange(selectedOrder.id, e.target.value as any)}
                  className="py-1.5 px-3 rounded-lg border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-800 dark:text-white font-semibold outline-none focus:border-brand-500"
                >
                  <option value="pending">Chờ xử lý</option>
                  <option value="confirmed">Đã xác nhận</option>
                  <option value="shipping">Đang giao hàng</option>
                  <option value="completed">Đã hoàn thành</option>
                  <option value="cancelled">Hủy đơn hàng</option>
                </select>
              </div>
            </div>

            {/* Customer & Shipping Details */}
            <div className="grid grid-cols-1 sm:grid-cols-2 gap-4">
              <div className="p-3.5 rounded-xl border border-slate-200/80 dark:border-slate-800 space-y-2">
                <div className="font-bold text-slate-900 dark:text-white flex items-center gap-1.5">
                  <User className="w-4 h-4 text-brand-600" />
                  <span>Thông tin khách hàng</span>
                </div>
                <div className="text-slate-600 dark:text-slate-300">
                  <span className="font-semibold text-slate-800 dark:text-white">{selectedOrder.customerName}</span>
                </div>
                <div className="text-slate-500 dark:text-slate-400 flex items-center gap-1.5">
                  <Phone className="w-3.5 h-3.5" />
                  <span>{selectedOrder.phone || selectedOrder.customerPhone}</span>
                </div>
                <div className="text-slate-500 dark:text-slate-400">
                  {selectedOrder.email || selectedOrder.customerEmail}
                </div>
              </div>

              <div className="p-3.5 rounded-xl border border-slate-200/80 dark:border-slate-800 space-y-2">
                <div className="font-bold text-slate-900 dark:text-white flex items-center gap-1.5">
                  <MapPin className="w-4 h-4 text-rose-500" />
                  <span>Địa chỉ giao hàng</span>
                </div>
                <div className="text-slate-600 dark:text-slate-300">
                  {selectedOrder.shippingAddress}
                </div>
                {selectedOrder.notes && (
                  <div className="text-[11px] text-amber-600 dark:text-amber-400 bg-amber-50 dark:bg-amber-950/40 p-1.5 rounded-lg">
                    Ghi chú: {selectedOrder.notes}
                  </div>
                )}
              </div>
            </div>

            {/* Items list */}
            <div>
              <div className="font-bold text-slate-900 dark:text-white mb-2 flex items-center gap-1.5">
                <Package className="w-4 h-4 text-brand-600" />
                <span>Danh sách sản phẩm ({selectedOrder.items.length})</span>
              </div>
              <div className="rounded-xl border border-slate-200/80 dark:border-slate-800 overflow-hidden">
                <table className="w-full text-left text-xs">
                  <thead className="bg-slate-50 dark:bg-slate-800/50 text-slate-500 border-b border-slate-100 dark:border-slate-800">
                    <tr>
                      <th className="py-2.5 px-3">Sản phẩm</th>
                      <th className="py-2.5 px-3 text-center">SL</th>
                      <th className="py-2.5 px-3 text-right">Đơn giá</th>
                      <th className="py-2.5 px-3 text-right">Thành tiền</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y divide-slate-100 dark:divide-slate-800">
                    {selectedOrder.items.map((item: any) => (
                      <tr key={item.productId}>
                        <td className="py-2.5 px-3">
                          <div className="flex items-center gap-2.5">
                            <img
                              src={item.image || item.productImage}
                              alt={item.productName}
                              className="w-10 h-10 rounded-lg object-cover border border-slate-200 dark:border-slate-800"
                            />
                            <div>
                              <div className="font-semibold text-slate-800 dark:text-white">
                                {item.productName}
                              </div>
                              <div className="text-[11px] text-slate-400">SKU: {item.sku || 'N/A'}</div>
                            </div>
                          </div>
                        </td>
                        <td className="py-2.5 px-3 text-center font-bold text-slate-700 dark:text-slate-300">
                          {item.quantity}
                        </td>
                        <td className="py-2.5 px-3 text-right text-slate-600 dark:text-slate-400">
                          {formatCurrency(item.price)}
                        </td>
                        <td className="py-2.5 px-3 text-right font-bold text-slate-900 dark:text-white">
                          {formatCurrency(item.price * item.quantity)}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            </div>

            {/* Financial Summary */}
            <div className="p-3.5 rounded-xl bg-slate-50 dark:bg-slate-800/60 border border-slate-200/80 dark:border-slate-800 space-y-2">
              <div className="flex justify-between text-slate-500">
                <span>Phương thức thanh toán:</span>
                <span className="font-semibold text-slate-800 dark:text-slate-200">
                  {selectedOrder.paymentMethod} ({selectedOrder.paymentStatus === 'paid' ? 'Đã thu tiền' : 'Chưa thu'})
                </span>
              </div>
              <div className="flex justify-between text-slate-500">
                <span>Phí vận chuyển:</span>
                <span className="font-semibold text-slate-800 dark:text-slate-200">
                  Miễn phí (Freeship)
                </span>
              </div>
              <div className="pt-2 border-t border-slate-200 dark:border-slate-700 flex justify-between items-center text-sm">
                <span className="font-bold text-slate-800 dark:text-white">Tổng cộng:</span>
                <span className="font-extrabold text-brand-600 dark:text-brand-400 text-base">
                  {formatCurrency(selectedOrder.totalAmount)}
                </span>
              </div>
            </div>
          </div>
        </Modal>
      )}
    </div>
  );
};
