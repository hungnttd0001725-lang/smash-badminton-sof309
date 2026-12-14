import React from 'react';
import { NavLink } from 'react-router-dom';
import { useStore } from '@/store/useStore';
import {
  LayoutDashboard,
  Package,
  Layers,
  ShoppingCart,
  Users,
  MessageSquare,
  BarChart3,
  Settings,
  ChevronLeft,
  ChevronRight,
  Zap,
} from 'lucide-react';
import { cn } from '@/lib/utils';

export const Sidebar: React.FC = () => {
  const {
    isSidebarCollapsed,
    toggleSidebar,
    isMobileSidebarOpen,
    setMobileSidebarOpen,
    conversations,
    settings,
  } = useStore();

  const totalUnread = conversations.reduce((acc, c) => acc + c.unreadCount, 0);

  const navItems = [
    { label: 'Tổng quan', path: '/', icon: LayoutDashboard },
    { label: 'Sản phẩm', path: '/products', icon: Package },
    { label: 'Danh mục', path: '/categories', icon: Layers },
    { label: 'Đơn hàng', path: '/orders', icon: ShoppingCart },
    { label: 'Đan vợt & Kỹ thuật', path: '/stringing', icon: Zap },
    { label: 'Khách hàng', path: '/customers', icon: Users },
    { label: 'Tin nhắn', path: '/messages', icon: MessageSquare, badge: totalUnread > 0 ? totalUnread : undefined },
    { label: 'Báo cáo số liệu', path: '/analytics', icon: BarChart3 },
    { label: 'Cài đặt hệ thống', path: '/settings', icon: Settings },
  ];

  const handleLinkClick = () => {
    if (isMobileSidebarOpen) {
      setMobileSidebarOpen(false);
    }
  };

  return (
    <>
      {/* Mobile Backdrop */}
      {isMobileSidebarOpen && (
        <div
          className="fixed inset-0 z-40 bg-slate-950/60 backdrop-blur-sm lg:hidden transition-opacity"
          onClick={() => setMobileSidebarOpen(false)}
        />
      )}

      {/* Sidebar Container */}
      <aside
        className={cn(
          'fixed top-0 bottom-0 left-0 z-40 flex flex-col bg-white dark:bg-slate-900 border-r border-slate-200/80 dark:border-slate-800 transition-all duration-300 ease-in-out',
          isSidebarCollapsed ? 'w-20' : 'w-64',
          isMobileSidebarOpen ? 'translate-x-0' : '-translate-x-full lg:translate-x-0'
        )}
      >
        {/* Brand Header */}
        <div className="flex items-center justify-between h-16 px-4 border-b border-slate-100 dark:border-slate-800/80">
          <div className="flex items-center gap-3 overflow-hidden">
            <div className="flex items-center justify-center w-10 h-10 rounded-xl bg-gradient-to-tr from-brand-600 to-indigo-500 text-white shadow-md shadow-brand-500/25 shrink-0">
              <Zap className="w-5 h-5 fill-current" />
            </div>
            {!isSidebarCollapsed && (
              <div className="flex flex-col text-left truncate">
                <span className="font-extrabold text-base tracking-tight text-slate-900 dark:text-white leading-none">
                  Badminton<span className="text-brand-600 dark:text-brand-400">Pro</span>
                </span>
                <span className="text-[11px] font-semibold text-slate-400 dark:text-slate-500 tracking-wider uppercase mt-1">
                  SaaS Enterprise
                </span>
              </div>
            )}
          </div>

          {/* Desktop Toggle Button */}
          <button
            onClick={toggleSidebar}
            className="hidden lg:flex items-center justify-center w-7 h-7 rounded-lg text-slate-400 hover:text-slate-600 dark:hover:text-slate-200 hover:bg-slate-100 dark:hover:bg-slate-800 transition-colors"
            title={isSidebarCollapsed ? 'Mở rộng menu' : 'Thu gọn menu'}
          >
            {isSidebarCollapsed ? <ChevronRight className="w-4 h-4" /> : <ChevronLeft className="w-4 h-4" />}
          </button>
        </div>

        {/* Navigation List */}
        <nav className="flex-1 px-3 py-4 space-y-1.5 overflow-y-auto custom-scrollbar">
          {navItems.map((item) => {
            const Icon = item.icon;
            return (
              <NavLink
                key={item.path}
                to={item.path}
                onClick={handleLinkClick}
                className={({ isActive }) =>
                  cn(
                    'group flex items-center gap-3 px-3 py-2.5 rounded-card text-sm font-semibold transition-all relative',
                    isActive
                      ? 'bg-brand-50/80 dark:bg-brand-950/40 text-brand-600 dark:text-brand-400 shadow-sm'
                      : 'text-slate-600 dark:text-slate-400 hover:bg-slate-50 dark:hover:bg-slate-800/60 hover:text-slate-900 dark:hover:text-white'
                  )
                }
              >
                {({ isActive }) => (
                  <>
                    <Icon
                      className={cn(
                        'w-5 h-5 shrink-0 transition-transform group-hover:scale-110',
                        isActive
                          ? 'text-brand-600 dark:text-brand-400'
                          : 'text-slate-400 dark:text-slate-500 group-hover:text-slate-700 dark:group-hover:text-slate-200'
                      )}
                    />
                    {!isSidebarCollapsed && (
                      <span className="truncate flex-1 text-left">{item.label}</span>
                    )}

                    {/* Unread badge */}
                    {item.badge !== undefined && (
                      <span
                        className={cn(
                          'px-2 py-0.5 text-xs font-bold rounded-full bg-rose-500 text-white',
                          isSidebarCollapsed && 'absolute top-1.5 right-1.5 w-2.5 h-2.5 p-0'
                        )}
                      >
                        {!isSidebarCollapsed && item.badge}
                      </span>
                    )}

                    {/* Active Accent Bar */}
                    {isActive && (
                      <span className="absolute left-0 top-2 bottom-2 w-1 rounded-r-full bg-brand-600 dark:bg-brand-500" />
                    )}
                  </>
                )}
              </NavLink>
            );
          })}
        </nav>

        {/* Bottom User Profile Section */}
        <div className="p-3 border-t border-slate-100 dark:border-slate-800/80">
          <div
            className={cn(
              'flex items-center gap-3 p-2 rounded-card bg-slate-50/80 dark:bg-slate-800/40 border border-slate-200/50 dark:border-slate-700/50 transition-colors',
              isSidebarCollapsed && 'justify-center p-1.5'
            )}
          >
            <div className="relative shrink-0">
              <img
                src={settings.profile.avatar}
                alt={settings.profile.fullName}
                className="w-9 h-9 rounded-full object-cover ring-2 ring-brand-500/20"
              />
              <span className="absolute bottom-0 right-0 w-2.5 h-2.5 rounded-full bg-emerald-500 ring-2 ring-white dark:ring-slate-900" />
            </div>

            {!isSidebarCollapsed && (
              <div className="flex flex-col min-w-0 text-left">
                <span className="text-xs font-bold text-slate-800 dark:text-slate-200 truncate">
                  {settings.profile.fullName}
                </span>
                <span className="text-[11px] text-slate-400 truncate">
                  {settings.profile.title}
                </span>
              </div>
            )}
          </div>
        </div>
      </aside>
    </>
  );
};
