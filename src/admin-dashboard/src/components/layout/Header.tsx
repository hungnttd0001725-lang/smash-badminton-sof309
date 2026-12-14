import React, { useState, useRef, useEffect } from 'react';
import { useStore } from '@/store/useStore';
import {
  Menu,
  Search,
  Bell,
  Sun,
  Moon,
  CheckCircle2,
  Package,
  AlertTriangle,
  User,
  Settings as SettingsIcon,
  LogOut,
  ExternalLink,
} from 'lucide-react';
import { useNavigate } from 'react-router-dom';

export const Header: React.FC = () => {
  const {
    theme,
    toggleTheme,
    setMobileSidebarOpen,
    settings,
    addToast,
  } = useStore();

  const [isSearchFocused, setIsSearchFocused] = useState(false);
  const [isNotificationOpen, setIsNotificationOpen] = useState(false);
  const [isProfileOpen, setIsProfileOpen] = useState(false);
  const notifRef = useRef<HTMLDivElement>(null);
  const profileRef = useRef<HTMLDivElement>(null);
  const navigate = useNavigate();

  // Close dropdowns on click outside
  useEffect(() => {
    const handleClickOutside = (e: MouseEvent) => {
      if (notifRef.current && !notifRef.current.contains(e.target as Node)) {
        setIsNotificationOpen(false);
      }
      if (profileRef.current && !profileRef.current.contains(e.target as Node)) {
        setIsProfileOpen(false);
      }
    };
    document.addEventListener('mousedown', handleClickOutside);
    return () => document.removeEventListener('mousedown', handleClickOutside);
  }, []);

  const notifications = [
    {
      id: 1,
      icon: <Package className="w-4 h-4 text-emerald-500" />,
      title: 'Đơn hàng mới #ORD-2026-8947',
      time: '5 phút trước',
      read: false,
    },
    {
      id: 2,
      icon: <AlertTriangle className="w-4 h-4 text-amber-500" />,
      title: 'Sản phẩm sắp hết hàng: Yonex Nanoflare 1000Z',
      time: '30 phút trước',
      read: false,
    },
    {
      id: 3,
      icon: <CheckCircle2 className="w-4 h-4 text-brand-500" />,
      title: 'Khách hàng thanh toán thành công VietQR (4.770.000 đ)',
      time: '2 giờ trước',
      read: true,
    },
  ];

  return (
    <header className="sticky top-0 z-30 flex items-center justify-between h-16 px-4 sm:px-6 bg-white/80 dark:bg-slate-900/80 backdrop-blur-md border-b border-slate-200/80 dark:border-slate-800 transition-colors">
      {/* Left: Mobile hamburger & Global Search */}
      <div className="flex items-center gap-3 flex-1 max-w-xl">
        <button
          onClick={() => setMobileSidebarOpen(true)}
          className="lg:hidden p-2 rounded-lg text-slate-500 hover:text-slate-700 dark:hover:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors"
          title="Mở menu"
        >
          <Menu className="w-5 h-5" />
        </button>

        {/* Global Search Bar */}
        <div
          className={`relative flex items-center w-full max-w-md transition-all rounded-card border ${
            isSearchFocused
              ? 'border-brand-500 ring-2 ring-brand-500/20 bg-white dark:bg-slate-900'
              : 'border-slate-200 dark:border-slate-800 bg-slate-50/80 dark:bg-slate-800/50'
          }`}
        >
          <Search className="w-4 h-4 ml-3 text-slate-400 shrink-0" />
          <input
            type="text"
            placeholder="Tìm kiếm sản phẩm, đơn hàng, khách hàng..."
            onFocus={() => setIsSearchFocused(true)}
            onBlur={() => setIsSearchFocused(false)}
            className="w-full py-2 pl-2.5 pr-10 text-xs sm:text-sm bg-transparent outline-none placeholder:text-slate-400 text-slate-900 dark:text-white"
          />
          <kbd className="hidden sm:inline-flex items-center gap-0.5 mr-2 px-1.5 py-0.5 text-[10px] font-semibold text-slate-400 bg-white dark:bg-slate-800 border border-slate-200 dark:border-slate-700 rounded shadow-xs">
            ⌘K
          </kbd>
        </div>
      </div>

      {/* Right: Actions, Theme, Notifications & User */}
      <div className="flex items-center gap-2 sm:gap-3">
        {/* Quick Portal Switch */}
        <a
          href="/"
          target="_blank"
          rel="noopener noreferrer"
          className="hidden md:inline-flex items-center gap-1.5 px-3 py-1.5 text-xs font-semibold text-slate-600 dark:text-slate-300 hover:text-brand-600 dark:hover:text-brand-400 rounded-lg hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors"
        >
          <span>Xem Cửa Hàng</span>
          <ExternalLink className="w-3.5 h-3.5" />
        </a>

        {/* Theme Toggle */}
        <button
          onClick={toggleTheme}
          className="p-2 rounded-xl text-slate-500 hover:text-slate-700 dark:hover:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors"
          title={theme === 'dark' ? 'Chuyển sang chế độ Sáng' : 'Chuyển sang chế độ Tối'}
        >
          {theme === 'dark' ? (
            <Sun className="w-5 h-5 text-amber-400 transition-transform rotate-0 hover:rotate-45" />
          ) : (
            <Moon className="w-5 h-5 text-slate-600 transition-transform rotate-0 hover:-rotate-12" />
          )}
        </button>

        {/* Notifications Dropdown */}
        <div className="relative" ref={notifRef}>
          <button
            onClick={() => setIsNotificationOpen(!isNotificationOpen)}
            className="relative p-2 rounded-xl text-slate-500 hover:text-slate-700 dark:hover:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors"
            title="Thông báo hệ thống"
          >
            <Bell className="w-5 h-5" />
            <span className="absolute top-1.5 right-1.5 w-2 h-2 rounded-full bg-rose-500 ring-2 ring-white dark:ring-slate-900" />
          </button>

          {isNotificationOpen && (
            <div className="absolute right-0 mt-2 w-80 sm:w-96 rounded-modal bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 shadow-dropdown overflow-hidden animate-in fade-in-50 zoom-in-95 duration-150">
              <div className="flex items-center justify-between px-4 py-3 border-b border-slate-100 dark:border-slate-800">
                <span className="text-sm font-bold text-slate-900 dark:text-white">
                  Thông báo hệ thống
                </span>
                <span className="text-xs font-semibold px-2 py-0.5 rounded-full bg-brand-50 text-brand-600 dark:bg-brand-950/50 dark:text-brand-400">
                  2 mới
                </span>
              </div>

              <div className="divide-y divide-slate-100 dark:divide-slate-800 max-h-80 overflow-y-auto custom-scrollbar">
                {notifications.map((n) => (
                  <div
                    key={n.id}
                    className={`flex items-start gap-3 p-3.5 hover:bg-slate-50 dark:hover:bg-slate-800/50 transition-colors cursor-pointer ${
                      !n.read ? 'bg-brand-50/30 dark:bg-brand-950/20' : ''
                    }`}
                  >
                    <div className="p-2 rounded-lg bg-slate-100 dark:bg-slate-800 shrink-0 mt-0.5">
                      {n.icon}
                    </div>
                    <div className="flex-1 min-w-0 text-left">
                      <p className="text-xs font-semibold text-slate-800 dark:text-slate-200 leading-snug">
                        {n.title}
                      </p>
                      <span className="text-[10px] text-slate-400 mt-1 block">
                        {n.time}
                      </span>
                    </div>
                  </div>
                ))}
              </div>

              <div className="p-2 border-t border-slate-100 dark:border-slate-800 text-center">
                <button
                  onClick={() => {
                    setIsNotificationOpen(false);
                    addToast('Đã đánh dấu đã đọc', 'Tất cả thông báo đã được lưu.', 'info');
                  }}
                  className="w-full py-1.5 text-xs font-medium text-brand-600 dark:text-brand-400 hover:underline"
                >
                  Đánh dấu tất cả là đã đọc
                </button>
              </div>
            </div>
          )}
        </div>

        {/* User Profile Dropdown */}
        <div className="relative" ref={profileRef}>
          <button
            onClick={() => setIsProfileOpen(!isProfileOpen)}
            className="flex items-center gap-2 p-1 pl-2 rounded-full border border-slate-200 dark:border-slate-800 hover:bg-slate-50 dark:hover:bg-slate-800/80 transition-colors"
          >
            <span className="hidden md:inline-block text-xs font-bold text-slate-700 dark:text-slate-300 max-w-[120px] truncate">
              {settings.profile.fullName}
            </span>
            <img
              src={settings.profile.avatar}
              alt={settings.profile.fullName}
              className="w-8 h-8 rounded-full object-cover ring-2 ring-brand-500/20"
            />
          </button>

          {isProfileOpen && (
            <div className="absolute right-0 mt-2 w-56 rounded-modal bg-white dark:bg-slate-900 border border-slate-200 dark:border-slate-800 shadow-dropdown overflow-hidden animate-in fade-in-50 zoom-in-95 duration-150">
              <div className="p-3 border-b border-slate-100 dark:border-slate-800 text-left">
                <p className="text-xs font-bold text-slate-900 dark:text-white truncate">
                  {settings.profile.fullName}
                </p>
                <p className="text-[11px] text-slate-400 truncate">
                  {settings.profile.email}
                </p>
              </div>

              <div className="py-1">
                <button
                  onClick={() => {
                    setIsProfileOpen(false);
                    navigate('/settings');
                  }}
                  className="flex items-center gap-2.5 w-full px-3.5 py-2 text-xs text-slate-700 dark:text-slate-300 hover:bg-slate-50 dark:hover:bg-slate-800 transition-colors text-left"
                >
                  <User className="w-4 h-4 text-slate-400" />
                  <span>Hồ sơ tài khoản</span>
                </button>

                <button
                  onClick={() => {
                    setIsProfileOpen(false);
                    navigate('/settings');
                  }}
                  className="flex items-center gap-2.5 w-full px-3.5 py-2 text-xs text-slate-700 dark:text-slate-300 hover:bg-slate-50 dark:hover:bg-slate-800 transition-colors text-left"
                >
                  <SettingsIcon className="w-4 h-4 text-slate-400" />
                  <span>Cài đặt hệ thống</span>
                </button>
              </div>

              <div className="p-1 border-t border-slate-100 dark:border-slate-800">
                <button
                  onClick={() => {
                    setIsProfileOpen(false);
                    addToast('Đăng xuất phiên làm việc', 'Hẹn gặp lại bạn!', 'info');
                  }}
                  className="flex items-center gap-2.5 w-full px-3 py-2 text-xs font-semibold text-rose-600 dark:text-rose-400 hover:bg-rose-50 dark:hover:bg-rose-950/30 rounded-lg transition-colors text-left"
                >
                  <LogOut className="w-4 h-4 text-rose-500" />
                  <span>Đăng xuất</span>
                </button>
              </div>
            </div>
          )}
        </div>
      </div>
    </header>
  );
};
