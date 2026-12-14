import React, { useState, useEffect, useMemo } from 'react';
import {
  Users, Search, UserCheck, UserX, Award, DollarSign,
  ShoppingBag, Phone, Mail, MapPin, Eye, RefreshCw, ShieldCheck
} from 'lucide-react';
import { useCustomerStore } from '../store';
import { useUIStore } from '../store/useUIStore';
import type { Customer, CustomerRole, CustomerStatus } from '../types/index';
import { formatCurrency, formatDate, formatDateTime } from '../lib/utils';
import { Modal, Badge, Pagination } from '../components/common';

const ITEMS_PER_PAGE = 8;

export default function Customers() {
  const { customers, loading, error, fetchCustomers } = useCustomerStore();
  const { addToast } = useUIStore();

  const [search, setSearch] = useState('');
  const [roleFilter, setRoleFilter] = useState<string>('all');
  const [statusFilter, setStatusFilter] = useState<string>('all');
  const [currentPage, setCurrentPage] = useState(1);
  const [selectedCustomer, setSelectedCustomer] = useState<Customer | null>(null);

  useEffect(() => {
    fetchCustomers();
  }, [fetchCustomers]);

  const filteredCustomers = useMemo(() => {
    return customers.filter((c) => {
      const matchSearch =
        c.fullName.toLowerCase().includes(search.toLowerCase()) ||
        c.email.toLowerCase().includes(search.toLowerCase()) ||
        c.phone.includes(search) ||
        c.code.toLowerCase().includes(search.toLowerCase());
      const matchRole = roleFilter === 'all' || c.role === roleFilter;
      const matchStatus = statusFilter === 'all' || c.status === statusFilter;
      return matchSearch && matchRole && matchStatus;
    });
  }, [customers, search, roleFilter, statusFilter]);

  const totalPages = Math.ceil(filteredCustomers.length / ITEMS_PER_PAGE);
  const paginatedCustomers = useMemo(() => {
    const start = (currentPage - 1) * ITEMS_PER_PAGE;
    return filteredCustomers.slice(start, start + ITEMS_PER_PAGE);
  }, [filteredCustomers, currentPage]);

  const totalSpentAll = customers.reduce((sum, c) => sum + c.totalSpent, 0);
  const activeCount = customers.filter((c) => c.status === 'Active').length;
  const vipCount = customers.filter((c) => c.loyaltyPoints >= 500).length;

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h2 className="text-xl font-bold text-slate-900 dark:text-white">
            Quản lý Khách hàng
          </h2>
          <p className="text-xs text-slate-500 dark:text-slate-400">
            Danh sách tài khoản thành viên, điểm tích lũy và lịch sử mua sắm thiết bị cầu lông
          </p>
        </div>
        <button
          onClick={() => fetchCustomers()}
          className="btn-secondary py-2 px-3 text-xs self-start sm:self-auto"
        >
          <RefreshCw size={14} className={loading ? 'animate-spin' : ''} /> Làm mới
        </button>
      </div>

      {/* KPI Cards */}
      <div className="grid grid-cols-2 lg:grid-cols-4 gap-4">
        <div className="card p-4 border border-slate-200/80 dark:border-slate-800">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-slate-500 dark:text-slate-400">Tổng khách hàng</span>
            <div className="w-8 h-8 rounded-lg bg-blue-100 dark:bg-blue-950/40 text-blue-600 flex items-center justify-center">
              <Users size={16} />
            </div>
          </div>
          <div className="text-2xl font-bold text-slate-900 dark:text-white mt-2">
            {customers.length}
          </div>
        </div>

        <div className="card p-4 border border-emerald-200 dark:border-emerald-900/40 bg-emerald-50/20">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-emerald-700 dark:text-emerald-400">Đang hoạt động</span>
            <div className="w-8 h-8 rounded-lg bg-emerald-100 dark:bg-emerald-950/40 text-emerald-600 flex items-center justify-center">
              <UserCheck size={16} />
            </div>
          </div>
          <div className="text-2xl font-bold text-emerald-700 dark:text-emerald-300 mt-2">
            {activeCount}
          </div>
        </div>

        <div className="card p-4 border border-amber-200 dark:border-amber-900/40 bg-amber-50/20">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-amber-700 dark:text-amber-400">Thành viên VIP (&#8805;500đ)</span>
            <div className="w-8 h-8 rounded-lg bg-amber-100 dark:bg-amber-950/40 text-amber-600 flex items-center justify-center">
              <Award size={16} />
            </div>
          </div>
          <div className="text-2xl font-bold text-amber-700 dark:text-amber-300 mt-2">
            {vipCount}
          </div>
        </div>

        <div className="card p-4 border border-purple-200 dark:border-purple-900/40 bg-purple-50/20">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-purple-700 dark:text-purple-400">Tổng chi tiêu tích lũy</span>
            <div className="w-8 h-8 rounded-lg bg-purple-100 dark:bg-purple-950/40 text-purple-600 flex items-center justify-center">
              <DollarSign size={16} />
            </div>
          </div>
          <div className="text-xl font-bold text-purple-700 dark:text-purple-300 mt-2 truncate">
            {formatCurrency(totalSpentAll)}
          </div>
        </div>
      </div>

      {/* Search & Filter Bar */}
      <div className="card p-4 flex flex-col sm:flex-row gap-3">
        <div className="relative flex-1">
          <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={16} />
          <input
            type="text"
            value={search}
            onChange={(e) => { setSearch(e.target.value); setCurrentPage(1); }}
            placeholder="Tìm theo tên, email, SĐT, mã ND/KH..."
            className="input pl-9 text-xs"
          />
        </div>
        <select
          value={roleFilter}
          onChange={(e) => { setRoleFilter(e.target.value); setCurrentPage(1); }}
          className="input text-xs sm:w-48"
        >
          <option value="all">Tất cả vai trò</option>
          <option value="Customer">Khách hàng</option>
          <option value="Staff">Nhân viên POS</option>
          <option value="Technician">Kỹ thuật viên</option>
          <option value="Warehouse">Thủ kho</option>
          <option value="Admin">Quản trị</option>
        </select>
        <select
          value={statusFilter}
          onChange={(e) => { setStatusFilter(e.target.value); setCurrentPage(1); }}
          className="input text-xs sm:w-44"
        >
          <option value="all">Tất cả trạng thái</option>
          <option value="Active">Hoạt động</option>
          <option value="Inactive">Vô hiệu hóa</option>
        </select>
      </div>

      {/* Customers Table */}
      <div className="card overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs">
            <thead className="bg-slate-50 dark:bg-slate-800/60 text-slate-500 uppercase tracking-wider font-semibold border-b border-slate-200 dark:border-slate-800">
              <tr>
                <th className="py-3 px-4">Mã KH</th>
                <th className="py-3 px-4">Khách hàng</th>
                <th className="py-3 px-4">Liên hệ</th>
                <th className="py-3 px-4 text-center">Vai trò</th>
                <th className="py-3 px-4 text-center">Điểm VIP</th>
                <th className="py-3 px-4 text-center">Đơn hàng</th>
                <th className="py-3 px-4">Tổng chi tiêu</th>
                <th className="py-3 px-4 text-center">Trạng thái</th>
                <th className="py-3 px-4 text-right">Chi tiết</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100 dark:divide-slate-800">
              {error ? (
                <tr>
                  <td colSpan={9} className="py-16 text-center">
                    <div className="flex flex-col items-center gap-3">
                      <div className="w-12 h-12 rounded-full bg-red-100 dark:bg-red-950/40 flex items-center justify-center text-red-500">
                        <UserX size={22} />
                      </div>
                      <p className="text-sm font-semibold text-red-600 dark:text-red-400">Không thể kết nối đến máy chủ</p>
                      <p className="text-xs text-slate-400 max-w-xs">Dữ liệu NGUOI_DUNG được tải từ database SQL thực tế.<br/>Hãy kiểm tra Java backend đang chạy tại localhost:8080.</p>
                      <button onClick={() => fetchCustomers()} className="btn-secondary py-1.5 px-4 text-xs mt-1">Thử lại</button>
                    </div>
                  </td>
                </tr>
              ) : paginatedCustomers.length === 0 ? (
                <tr>
                  <td colSpan={9} className="py-16 text-center">
                    <div className="flex flex-col items-center gap-3">
                      <div className="w-12 h-12 rounded-full bg-slate-100 dark:bg-slate-800 flex items-center justify-center text-slate-400">
                        <Users size={22} />
                      </div>
                      <p className="text-sm font-semibold text-slate-600 dark:text-slate-300">Chưa có khách hàng đăng ký</p>
                      <p className="text-xs text-slate-400">Khách hàng sẽ xuất hiện tại đây khi họ tạo tài khoản trên website.</p>
                    </div>
                  </td>
                </tr>
              ) : (
                paginatedCustomers.map((c) => (
                  <tr
                    key={c.id}
                    className="hover:bg-slate-50/70 dark:hover:bg-slate-800/30 transition-colors"
                  >
                    <td className="py-3 px-4 font-mono font-semibold text-brand-600 dark:text-brand-400">
                      {c.code}
                    </td>
                    <td className="py-3 px-4">
                      <div className="font-semibold text-slate-900 dark:text-white">
                        {c.fullName}
                      </div>
                      <div className="text-[11px] text-slate-400">
                        Gia nhập: {formatDate(c.createdAt)}
                      </div>
                    </td>
                    <td className="py-3 px-4">
                      <div className="text-slate-700 dark:text-slate-300 font-medium">
                        {c.phone}
                      </div>
                      <div className="text-[11px] text-slate-400 truncate max-w-[160px]">
                        {c.email}
                      </div>
                    </td>
                    <td className="py-3 px-4 text-center">
                      <Badge variant={
                        c.role === 'Admin' ? 'purple' :
                        c.role === 'Staff' ? 'blue' :
                        c.role === 'Technician' ? 'orange' :
                        c.role === 'Warehouse' ? 'amber' : 'gray'
                      }>
                        {c.role === 'Admin' ? 'Quản trị' :
                         c.role === 'Staff' ? 'Nhân viên' :
                         c.role === 'Technician' ? 'KTV Căng' :
                         c.role === 'Warehouse' ? 'Thủ kho' : 'Khách hàng'}
                      </Badge>
                    </td>
                    <td className="py-3 px-4 text-center">
                      <span className="font-bold text-amber-600 dark:text-amber-400">
                        {c.loyaltyPoints} pts
                      </span>
                    </td>
                    <td className="py-3 px-4 text-center font-semibold text-slate-700 dark:text-slate-300">
                      {c.totalOrders} đơn
                    </td>
                    <td className="py-3 px-4 font-bold text-slate-900 dark:text-white">
                      {formatCurrency(c.totalSpent)}
                    </td>
                    <td className="py-3 px-4 text-center">
                      <Badge variant={c.status === 'Active' ? 'green' : 'red'}>
                        {c.status === 'Active' ? 'Hoạt động' : 'Tạm khóa'}
                      </Badge>
                    </td>
                    <td className="py-3 px-4 text-right">
                      <button
                        onClick={() => setSelectedCustomer(c)}
                        className="btn-ghost p-1.5 text-brand-600 hover:text-brand-700 dark:text-brand-400"
                        title="Xem hồ sơ"
                      >
                        <Eye size={15} />
                      </button>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>

        {/* Pagination */}
        <div className="px-4 py-2 border-t border-slate-200 dark:border-slate-800 flex items-center justify-between">
          <span className="text-xs text-slate-500">
            Hiển thị {paginatedCustomers.length} trên {filteredCustomers.length} khách hàng
          </span>
          <Pagination
            page={currentPage}
            totalPages={totalPages}
            onPageChange={(p) => setCurrentPage(p)}
          />
        </div>
      </div>

      {/* Customer Profile Modal */}
      <Modal
        open={selectedCustomer !== null}
        title={selectedCustomer ? `Hồ sơ: ${selectedCustomer.fullName}` : ''}
        onClose={() => setSelectedCustomer(null)}
        size="md"
      >
        {selectedCustomer && (
          <div className="space-y-4 text-xs">
            <div className="flex items-center gap-3 pb-3 border-b border-slate-100 dark:border-slate-800">
              <div className="w-12 h-12 rounded-xl bg-brand-100 dark:bg-brand-950 text-brand-600 dark:text-brand-400 flex items-center justify-center font-bold text-base">
                {selectedCustomer.fullName.charAt(0)}
              </div>
              <div>
                <h4 className="text-sm font-bold text-slate-900 dark:text-white">
                  {selectedCustomer.fullName} ({selectedCustomer.code})
                </h4>
                <div className="flex items-center gap-2 mt-1">
                  <Badge variant={selectedCustomer.role === 'Admin' ? 'purple' : 'blue'}>
                    {selectedCustomer.role}
                  </Badge>
                  <Badge variant={selectedCustomer.status === 'Active' ? 'green' : 'red'}>
                    {selectedCustomer.status === 'Active' ? 'Đang hoạt động' : 'Đã khóa'}
                  </Badge>
                </div>
              </div>
            </div>

            <div className="space-y-2">
              <div className="flex items-center gap-2 text-slate-700 dark:text-slate-300">
                <Phone size={14} className="text-brand-600" />
                <span>Số điện thoại: <strong>{selectedCustomer.phone}</strong></span>
              </div>
              <div className="flex items-center gap-2 text-slate-700 dark:text-slate-300">
                <Mail size={14} className="text-brand-600" />
                <span>Email: <strong>{selectedCustomer.email}</strong></span>
              </div>
              <div className="flex items-start gap-2 text-slate-700 dark:text-slate-300">
                <MapPin size={14} className="text-brand-600 mt-0.5" />
                <span>Địa chỉ: <strong>{selectedCustomer.address}</strong></span>
              </div>
            </div>

            <div className="grid grid-cols-3 gap-3 p-3 bg-slate-50 dark:bg-slate-800/40 rounded-xl text-center">
              <div>
                <span className="text-slate-400 block">Đơn mua</span>
                <span className="font-bold text-sm text-slate-900 dark:text-white">{selectedCustomer.totalOrders}</span>
              </div>
              <div>
                <span className="text-slate-400 block">Tích lũy</span>
                <span className="font-bold text-sm text-amber-600">{selectedCustomer.loyaltyPoints} điểm</span>
              </div>
              <div>
                <span className="text-slate-400 block">Tổng chi tiêu</span>
                <span className="font-bold text-sm text-brand-600">{formatCurrency(selectedCustomer.totalSpent)}</span>
              </div>
            </div>

            <div className="text-[11px] text-slate-400 space-y-1">
              <p>Ngày tạo tài khoản: {formatDateTime(selectedCustomer.createdAt)}</p>
              <p>Đơn mua gần nhất: {selectedCustomer.lastOrderAt ? formatDateTime(selectedCustomer.lastOrderAt) : 'Chưa có đơn hàng'}</p>
            </div>

            <div className="flex justify-end pt-2">
              <button
                onClick={() => setSelectedCustomer(null)}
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
