import React, { useState } from 'react';
import { useLocation } from 'react-router-dom';
import { Menu, Sun, Moon, Bell, Search, X, CheckCircle2, ShoppingCart, Package, AlertTriangle } from 'lucide-react';
import { useUIStore } from '../../store/useUIStore';
import { cn } from '../../lib/utils';

const ROUTE_TITLES: Record<string, string> = {
  '/dashboard': 'Dashboard',
  '/products': 'Quản lý Sản phẩm',
  '/categories': 'Quản lý Danh mục',
  '/orders': 'Quản lý Đơn hàng',
  '/customers': 'Quản lý Khách hàng',
  '/analytics': 'Báo cáo & Thống kê',
  '/messages': 'Tin nhắn',
  '/settings': 'Cài đặt hệ thống',
};

const MOCK_NOTIFICATIONS = [
  { id: 1, type: 'order', title: 'Đơn hàng mới #DH00004', body: 'Phạm Thị Hoa vừa đặt đơn 2.130.000₫', read: false, time: '5 phút trước', icon: ShoppingCart },
  { id: 2, type: 'payment', title: 'Xác nhận chuyển khoản', body: 'Lê Văn Hùng gửi xác nhận CK đơn #DH00003', read: false, time: '1 giờ trước', icon: CheckCircle2 },
  { id: 3, type: 'stock', title: 'Cảnh báo tồn kho', body: 'Dây cước BG65 còn 3 cuộn (dưới ngưỡng)', read: true, time: '2 giờ trước', icon: Package },
  { id: 4, type: 'system', title: 'Hệ thống bình thường', body: 'Tất cả dịch vụ hoạt động ổn định', read: true, time: '1 ngày trước', icon: AlertTriangle },
];

export function Header() {
  const location = useLocation();
  const { theme, setTheme, setMobileSidebar, sidebarCollapsed } = useUIStore();
  const [notifOpen, setNotifOpen] = useState(false);
  const [searchOpen, setSearchOpen] = useState(false);

  const title = ROUTE_TITLES[location.pathname] ?? 'Admin';
  const unreadCount = MOCK_NOTIFICATIONS.filter((n) => !n.read).length;

  return (
    <header className={cn(
      'fixed top-0 right-0 z-30 flex items-center gap-3 h-16 px-4 md:px-6',
      'bg-white/80 dark:bg-slate-900/80 backdrop-blur-md',
      'border-b border-slate-200 dark:border-slate-800',
      'transition-all duration-300',
      sidebarCollapsed ? 'left-[72px]' : 'left-[260px]',
      'max-lg:left-0'
    )}>
      {/* Mobile menu button */}
      <button
        className="lg:hidden btn-ghost p-2"
        onClick={() => setMobileSidebar(true)}
        aria-label="Mở menu"
      >
        <Menu size={20} />
      </button>

      {/* Title */}
      <div className="flex-1">
        <h1 className="text-base font-semibold text-slate-900 dark:text-white">{title}</h1>
      </div>

      {/* Search toggle */}
      {searchOpen ? (
        <div className="flex items-center gap-2 flex-1 max-w-xs animate-in">
          <Search size={16} className="text-slate-400 flex-shrink-0" />
          <input autoFocus className="input py-1.5 text-sm" placeholder="Tìm kiếm nhanh…" />
          <button onClick={() => setSearchOpen(false)} className="btn-ghost p-1">
            <X size={16} />
          </button>
        </div>
      ) : (
        <button
          onClick={() => setSearchOpen(true)}
          className="btn-ghost p-2 hidden sm:flex"
          aria-label="Tìm kiếm"
        >
          <Search size={18} />
        </button>
      )}

      {/* Theme toggle */}
      <button
        onClick={() => setTheme(theme === 'light' ? 'dark' : 'light')}
        className="btn-ghost p-2"
        aria-label="Đổi giao diện"
      >
        {theme === 'dark' ? <Sun size={18} /> : <Moon size={18} />}
      </button>

      {/* Notifications */}
      <div className="relative">
        <button
          onClick={() => setNotifOpen(!notifOpen)}
          className="btn-ghost p-2 relative"
          aria-label={`${unreadCount} thông báo chưa đọc`}
        >
          <Bell size={18} />
          {unreadCount > 0 && (
            <span className="absolute top-1 right-1 w-4 h-4 bg-red-500 text-white text-[9px] font-bold rounded-full flex items-center justify-center">
              {unreadCount}
            </span>
          )}
        </button>

        {notifOpen && (
          <>
            <div className="fixed inset-0 z-10" onClick={() => setNotifOpen(false)} />
            <div className="absolute right-0 top-full mt-2 w-80 card shadow-modal z-20 animate-in overflow-hidden">
              <div className="flex items-center justify-between px-4 py-3 border-b border-slate-100 dark:border-slate-800">
                <span className="text-sm font-semibold text-slate-900 dark:text-white">Thông báo</span>
                {unreadCount > 0 && <span className="badge bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-400">{unreadCount} mới</span>}
              </div>
              <div className="max-h-80 overflow-y-auto">
                {MOCK_NOTIFICATIONS.map((n) => (
                  <div key={n.id} className={cn(
                    'flex items-start gap-3 px-4 py-3 border-b last:border-0 border-slate-100 dark:border-slate-800 cursor-pointer hover:bg-slate-50 dark:hover:bg-slate-800/50',
                    !n.read && 'bg-brand-50 dark:bg-brand-900/10'
                  )}>
                    <div className={cn('w-8 h-8 rounded-lg flex items-center justify-center flex-shrink-0 mt-0.5',
                      n.type === 'order' ? 'bg-blue-100 dark:bg-blue-900/30 text-blue-600' :
                      n.type === 'payment' ? 'bg-green-100 dark:bg-green-900/30 text-green-600' :
                      n.type === 'stock' ? 'bg-orange-100 dark:bg-orange-900/30 text-orange-600' :
                      'bg-slate-100 dark:bg-slate-800 text-slate-500'
                    )}>
                      <n.icon size={14} />
                    </div>
                    <div className="min-w-0 flex-1">
                      <p className="text-xs font-semibold text-slate-900 dark:text-white leading-tight">{n.title}</p>
                      <p className="text-xs text-slate-500 dark:text-slate-400 mt-0.5 leading-relaxed">{n.body}</p>
                      <p className="text-[10px] text-slate-400 mt-1">{n.time}</p>
                    </div>
                    {!n.read && <div className="w-2 h-2 rounded-full bg-brand-500 flex-shrink-0 mt-1.5" />}
                  </div>
                ))}
              </div>
            </div>
          </>
        )}
      </div>

      {/* User avatar */}
      <div className="flex items-center gap-2 pl-2 border-l border-slate-200 dark:border-slate-700">
        <div className="w-8 h-8 rounded-lg bg-brand-600 flex items-center justify-center text-white font-bold text-sm">
          QT
        </div>
        <div className="hidden md:block">
          <p className="text-xs font-semibold text-slate-900 dark:text-white leading-tight">Quản Trị Viên</p>
          <p className="text-[10px] text-brand-600 dark:text-brand-400">Admin</p>
        </div>
      </div>
    </header>
  );
}
