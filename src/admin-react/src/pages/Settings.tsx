import React, { useState } from 'react';
import {
  Store, Truck, CreditCard, Shield, Save, CheckCircle2,
  Phone, Mail, MapPin, Globe, Lock, User, RefreshCw
} from 'lucide-react';
import { useUIStore } from '../store/useUIStore';

export default function Settings() {
  const { addToast } = useUIStore();
  const [activeTab, setActiveTab] = useState<'store' | 'shipping' | 'payment' | 'admin'>('store');

  // Store Info State
  const [storeInfo, setStoreInfo] = useState({
    shopName: 'BadmintonShop Việt Nam',
    slogan: 'Hệ thống phân phối vợt & phụ kiện cầu lông chính hãng toàn quốc',
    hotline: '0914 340 309',
    email: 'contact@badmintonshop.vn',
    address: '123 Trần Phú, Phường Hải Châu 1, Quận Hải Châu, TP. Đà Nẵng',
    openingHours: '08:00 - 21:30 hàng ngày',
  });

  // Shipping State
  const [shippingConfig, setShippingConfig] = useState({
    standardFee: 30000,
    freeShippingThreshold: 2000000,
    enableExpress: true,
    expressFee: 50000,
    activePartners: ['Giao Hàng Tiết Kiệm (GHTK)', 'Viettel Post', 'GrabExpress'],
  });

  // Payment State
  const [paymentConfig, setPaymentConfig] = useState({
    enableCOD: true,
    enableBankTransfer: true,
    bankName: 'Ngân hàng TMCP Quân Đội (MB Bank)',
    accountNumber: '0914340309',
    accountHolder: 'NGUYEN TIEN DAT',
    transferSyntax: 'DH{Mã_đơn} {SĐT}',
  });

  // Admin Profile State
  const [adminProfile, setAdminProfile] = useState({
    name: 'Quản Trị Viên',
    email: 'admin@badmintonshop.vn',
    currentPassword: '',
    newPassword: '',
    confirmPassword: '',
  });

  const handleSave = (e: React.FormEvent) => {
    e.preventDefault();
    addToast({
      type: 'success',
      title: 'Đã lưu cấu hình',
      message: 'Các thay đổi thiết lập hệ thống đã được cập nhật thành công.',
    });
  };

  return (
    <div className="space-y-6">
      {/* Header */}
      <div>
        <h2 className="text-xl font-bold text-slate-900 dark:text-white">
          Cài đặt Hệ thống
        </h2>
        <p className="text-xs text-slate-500 dark:text-slate-400">
          Cấu hình thông tin cửa hàng BadmintonShop, biểu phí vận chuyển, cổng thanh toán và bảo mật
        </p>
      </div>

      {/* Tabs */}
      <div className="flex border-b border-slate-200 dark:border-slate-800 gap-4 overflow-x-auto text-xs font-semibold">
        <button
          onClick={() => setActiveTab('store')}
          className={`pb-3 flex items-center gap-2 transition-colors border-b-2 whitespace-nowrap ${
            activeTab === 'store'
              ? 'border-brand-600 text-brand-600 dark:text-brand-400'
              : 'border-transparent text-slate-500 hover:text-slate-700 dark:hover:text-slate-300'
          }`}
        >
          <Store size={15} /> Thông tin cửa hàng
        </button>
        <button
          onClick={() => setActiveTab('shipping')}
          className={`pb-3 flex items-center gap-2 transition-colors border-b-2 whitespace-nowrap ${
            activeTab === 'shipping'
              ? 'border-brand-600 text-brand-600 dark:text-brand-400'
              : 'border-transparent text-slate-500 hover:text-slate-700 dark:hover:text-slate-300'
          }`}
        >
          <Truck size={15} /> Vận chuyển & Giao hàng
        </button>
        <button
          onClick={() => setActiveTab('payment')}
          className={`pb-3 flex items-center gap-2 transition-colors border-b-2 whitespace-nowrap ${
            activeTab === 'payment'
              ? 'border-brand-600 text-brand-600 dark:text-brand-400'
              : 'border-transparent text-slate-500 hover:text-slate-700 dark:hover:text-slate-300'
          }`}
        >
          <CreditCard size={15} /> Phương thức thanh toán
        </button>
        <button
          onClick={() => setActiveTab('admin')}
          className={`pb-3 flex items-center gap-2 transition-colors border-b-2 whitespace-nowrap ${
            activeTab === 'admin'
              ? 'border-brand-600 text-brand-600 dark:text-brand-400'
              : 'border-transparent text-slate-500 hover:text-slate-700 dark:hover:text-slate-300'
          }`}
        >
          <Shield size={15} /> Tài khoản & Bảo mật
        </button>
      </div>

      {/* Tab Contents */}
      <form onSubmit={handleSave} className="space-y-6">
        {/* Tab 1: Store info */}
        {activeTab === 'store' && (
          <div className="card p-6 space-y-4">
            <h3 className="text-sm font-bold text-slate-900 dark:text-white pb-2 border-b border-slate-100 dark:border-slate-800">
              Thông tin nhận diện cửa hàng
            </h3>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Tên cửa hàng / Thương hiệu
                </label>
                <input
                  type="text"
                  value={storeInfo.shopName}
                  onChange={(e) => setStoreInfo({ ...storeInfo, shopName: e.target.value })}
                  className="input text-xs"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Khẩu hiệu / Slogan
                </label>
                <input
                  type="text"
                  value={storeInfo.slogan}
                  onChange={(e) => setStoreInfo({ ...storeInfo, slogan: e.target.value })}
                  className="input text-xs"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Số điện thoại Hotline
                </label>
                <input
                  type="text"
                  value={storeInfo.hotline}
                  onChange={(e) => setStoreInfo({ ...storeInfo, hotline: e.target.value })}
                  className="input text-xs"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Email hỗ trợ khách hàng
                </label>
                <input
                  type="email"
                  value={storeInfo.email}
                  onChange={(e) => setStoreInfo({ ...storeInfo, email: e.target.value })}
                  className="input text-xs"
                />
              </div>

              <div className="md:col-span-2">
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Địa chỉ showroom chính
                </label>
                <input
                  type="text"
                  value={storeInfo.address}
                  onChange={(e) => setStoreInfo({ ...storeInfo, address: e.target.value })}
                  className="input text-xs"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Thời gian hoạt động
                </label>
                <input
                  type="text"
                  value={storeInfo.openingHours}
                  onChange={(e) => setStoreInfo({ ...storeInfo, openingHours: e.target.value })}
                  className="input text-xs"
                />
              </div>
            </div>
          </div>
        )}

        {/* Tab 2: Shipping */}
        {activeTab === 'shipping' && (
          <div className="card p-6 space-y-4">
            <h3 className="text-sm font-bold text-slate-900 dark:text-white pb-2 border-b border-slate-100 dark:border-slate-800">
              Chính sách phí vận chuyển
            </h3>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Phí giao hàng tiêu chuẩn (VND)
                </label>
                <input
                  type="number"
                  step="1000"
                  value={shippingConfig.standardFee}
                  onChange={(e) => setShippingConfig({ ...shippingConfig, standardFee: Number(e.target.value) })}
                  className="input text-xs"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Ngưỡng miễn phí vận chuyển (Freeship từ đơn)
                </label>
                <input
                  type="number"
                  step="50000"
                  value={shippingConfig.freeShippingThreshold}
                  onChange={(e) => setShippingConfig({ ...shippingConfig, freeShippingThreshold: Number(e.target.value) })}
                  className="input text-xs"
                />
                <p className="text-[10px] text-slate-400 mt-1">Đơn hàng đạt giá trị này sẽ tự động giảm phí ship về 0đ</p>
              </div>

              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Phí giao hỏa tốc nội thành (VND)
                </label>
                <input
                  type="number"
                  step="5000"
                  value={shippingConfig.expressFee}
                  onChange={(e) => setShippingConfig({ ...shippingConfig, expressFee: Number(e.target.value) })}
                  className="input text-xs"
                />
              </div>

              <div className="md:col-span-2">
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-2">
                  Đối tác vận chuyển tích hợp
                </label>
                <div className="flex flex-wrap gap-2">
                  {shippingConfig.activePartners.map((p, i) => (
                    <span key={i} className="badge bg-emerald-50 text-brand-700 dark:bg-emerald-950/40 dark:text-brand-300 border border-emerald-200 dark:border-emerald-800">
                      ✓ {p}
                    </span>
                  ))}
                </div>
              </div>
            </div>
          </div>
        )}

        {/* Tab 3: Payment */}
        {activeTab === 'payment' && (
          <div className="card p-6 space-y-4">
            <h3 className="text-sm font-bold text-slate-900 dark:text-white pb-2 border-b border-slate-100 dark:border-slate-800">
              Phương thức thanh toán chấp nhận
            </h3>
            <div className="space-y-4">
              <div className="flex items-center justify-between p-3 rounded-xl border border-slate-200 dark:border-slate-800">
                <div>
                  <h4 className="text-xs font-bold text-slate-900 dark:text-white">Thanh toán khi nhận hàng (COD)</h4>
                  <p className="text-[11px] text-slate-500">Khách hàng thanh toán tiền mặt trực tiếp cho shipper khi giao nhận</p>
                </div>
                <input
                  type="checkbox"
                  checked={paymentConfig.enableCOD}
                  onChange={(e) => setPaymentConfig({ ...paymentConfig, enableCOD: e.target.checked })}
                  className="w-4 h-4 text-brand-600 rounded"
                />
              </div>

              <div className="flex items-center justify-between p-3 rounded-xl border border-slate-200 dark:border-slate-800">
                <div>
                  <h4 className="text-xs font-bold text-slate-900 dark:text-white">Chuyển khoản ngân hàng trực tiếp (QR / Banking)</h4>
                  <p className="text-[11px] text-slate-500">Khách hàng quét mã QR hoặc chuyển khoản theo số tài khoản chỉ định</p>
                </div>
                <input
                  type="checkbox"
                  checked={paymentConfig.enableBankTransfer}
                  onChange={(e) => setPaymentConfig({ ...paymentConfig, enableBankTransfer: e.target.checked })}
                  className="w-4 h-4 text-brand-600 rounded"
                />
              </div>

              {paymentConfig.enableBankTransfer && (
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4 pt-2">
                  <div>
                    <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                      Ngân hàng
                    </label>
                    <input
                      type="text"
                      value={paymentConfig.bankName}
                      onChange={(e) => setPaymentConfig({ ...paymentConfig, bankName: e.target.value })}
                      className="input text-xs"
                    />
                  </div>

                  <div>
                    <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                      Số tài khoản thụ hưởng
                    </label>
                    <input
                      type="text"
                      value={paymentConfig.accountNumber}
                      onChange={(e) => setPaymentConfig({ ...paymentConfig, accountNumber: e.target.value })}
                      className="input font-mono text-xs"
                    />
                  </div>

                  <div>
                    <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                      Tên chủ tài khoản
                    </label>
                    <input
                      type="text"
                      value={paymentConfig.accountHolder}
                      onChange={(e) => setPaymentConfig({ ...paymentConfig, accountHolder: e.target.value })}
                      className="input text-xs"
                    />
                  </div>

                  <div>
                    <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                      Cú pháp nội dung chuyển khoản
                    </label>
                    <input
                      type="text"
                      value={paymentConfig.transferSyntax}
                      onChange={(e) => setPaymentConfig({ ...paymentConfig, transferSyntax: e.target.value })}
                      className="input font-mono text-xs"
                    />
                  </div>
                </div>
              )}
            </div>
          </div>
        )}

        {/* Tab 4: Admin Profile */}
        {activeTab === 'admin' && (
          <div className="card p-6 space-y-4">
            <h3 className="text-sm font-bold text-slate-900 dark:text-white pb-2 border-b border-slate-100 dark:border-slate-800">
              Thông tin bảo mật quản trị viên
            </h3>
            <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Tên hiển thị
                </label>
                <input
                  type="text"
                  value={adminProfile.name}
                  onChange={(e) => setAdminProfile({ ...adminProfile, name: e.target.value })}
                  className="input text-xs"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Email đăng nhập
                </label>
                <input
                  type="email"
                  value={adminProfile.email}
                  onChange={(e) => setAdminProfile({ ...adminProfile, email: e.target.value })}
                  className="input text-xs"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Mật khẩu mới (để trống nếu không đổi)
                </label>
                <input
                  type="password"
                  value={adminProfile.newPassword}
                  onChange={(e) => setAdminProfile({ ...adminProfile, newPassword: e.target.value })}
                  placeholder="••••••••"
                  className="input text-xs"
                />
              </div>

              <div>
                <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                  Xác nhận mật khẩu mới
                </label>
                <input
                  type="password"
                  value={adminProfile.confirmPassword}
                  onChange={(e) => setAdminProfile({ ...adminProfile, confirmPassword: e.target.value })}
                  placeholder="••••••••"
                  className="input text-xs"
                />
              </div>
            </div>
          </div>
        )}

        {/* Save Bar */}
        <div className="flex justify-end pt-2">
          <button
            type="submit"
            className="btn-primary py-2.5 px-6 text-xs font-semibold flex items-center gap-2 shadow-soft"
          >
            <Save size={15} /> Lưu toàn bộ cài đặt
          </button>
        </div>
      </form>
    </div>
  );
}
