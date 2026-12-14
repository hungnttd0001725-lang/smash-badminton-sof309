import React, { useState } from 'react';
import { NavLink, useNavigate } from 'react-router-dom';
import {
  LayoutDashboard, Package, Grid3X3, ShoppingCart, Users, BarChart3,
  MessageSquare, Settings, ChevronLeft, ChevronRight, BadgeCheck, LogOut,
  Monitor, ExternalLink, ChevronDown, ChevronUp, Shield,
} from 'lucide-react';
import { useUIStore } from '../../store/useUIStore';
import { cn } from '../../lib/utils';

const NAV_ITEMS = [
  { to: '/dashboard', label: 'Dashboard', icon: LayoutDashboard },
  { to: '/products',  label: 'Sản phẩm',  icon: Package },
  { to: '/categories',label: 'Danh mục',  icon: Grid3X3 },
  { to: '/orders',    label: 'Đơn hàng',  icon: ShoppingCart },
  { to: '/customers', label: 'Khách hàng',icon: Users },
  { to: '/analytics', label: 'Báo cáo',   icon: BarChart3 },
  { to: '/messages',  label: 'Tin nhắn',  icon: MessageSquare },
  { to: '/settings',  label: 'Cài đặt',   icon: Settings },
];

// JSP APEX 4.0 admin — Panel V1
const JSP_ADMIN_URL = 'http://localhost:8080/badmintonshop.vn/admin/dashboard/V1';
// React admin — Panel V2 (served via Java backend proxy or standalone)
const REACT_ADMIN_URL = 'http://localhost:8080/badmintonshop.vn/admin/dashboard/V2';

export function Sidebar() {
  const { sidebarCollapsed, mobileSidebarOpen, setMobileSidebar, toggleSidebar } = useUIStore();
  const navigate = useNavigate();
  const [panelOpen, setPanelOpen] = useState(false);

  const handleLogout = () => {
    // Connect to Java backend /logout when integrated
    navigate('/dashboard');
  };

  return (
    <>
      {/* Mobile backdrop */}
      {mobileSidebarOpen && (
        <div
          className="fixed inset-0 z-40 bg-slate-950/50 backdrop-blur-sm lg:hidden"
          onClick={() => setMobileSidebar(false)}
        />
      )}

      <aside
        className={cn(
          'fixed inset-y-0 left-0 z-50 flex flex-col bg-white dark:bg-slate-900',
          'border-r border-slate-200 dark:border-slate-800 shadow-soft',
          'transition-all duration-300 ease-in-out',
          sidebarCollapsed ? 'w-[72px]' : 'w-[260px]',
          // Mobile
          'lg:translate-x-0',
          mobileSidebarOpen ? 'translate-x-0' : '-translate-x-full lg:translate-x-0'
        )}
      >
        {/* Brand */}
        <div className={cn(
          'flex items-center gap-3 px-4 h-16 border-b border-slate-200 dark:border-slate-800',
          sidebarCollapsed && 'justify-center px-2'
        )}>
          <div className="flex-shrink-0 w-9 h-9 bg-brand-600 rounded-xl flex items-center justify-center shadow-soft">
            <span className="text-white text-base">🏸</span>
          </div>
          {!sidebarCollapsed && (
            <div className="min-w-0">
              <div className="text-sm font-bold text-slate-900 dark:text-white leading-tight truncate">
                BadmintonShop
              </div>
              <div className="text-xs text-brand-600 dark:text-brand-400 font-semibold flex items-center gap-1">
                <BadgeCheck size={10} /> Admin Dashboard
              </div>
            </div>
          )}
        </div>

        {/* Nav */}
        <nav className="flex-1 overflow-y-auto overflow-x-hidden px-3 py-4 space-y-0.5">
          {!sidebarCollapsed && (
            <p className="text-xs font-semibold text-slate-400 dark:text-slate-500 uppercase tracking-wider px-3 mb-3">
              Chức năng
            </p>
          )}
          {NAV_ITEMS.map(({ to, label, icon: Icon }) => (
            <NavLink
              key={to}
              to={to}
              title={sidebarCollapsed ? label : undefined}
              onClick={() => setMobileSidebar(false)}
              className={({ isActive }) =>
                cn(
                  'sidebar-link group',
                  isActive && 'active',
                  sidebarCollapsed && 'justify-center px-2'
                )
              }
            >
              <Icon size={18} className="sidebar-icon flex-shrink-0" />
              {!sidebarCollapsed && <span className="truncate">{label}</span>}
            </NavLink>
          ))}

          {/* ─── Panel Switcher Section ──────────────────────────── */}
          {!sidebarCollapsed && (
            <>
              <p className="text-xs font-semibold text-slate-400 dark:text-slate-500 uppercase tracking-wider px-3 pt-4 mb-2">
                Quản Trị Viên Admin
              </p>
              <button
                onClick={() => setPanelOpen((v) => !v)}
                className={cn(
                  'sidebar-link w-full group',
                  panelOpen && 'bg-brand-50 dark:bg-brand-900/20 text-brand-700 dark:text-brand-300'
                )}
              >
                <Shield size={18} className="sidebar-icon flex-shrink-0 text-brand-500" />
                <span className="truncate flex-1 text-left">Chọn phiên bảng</span>
                {panelOpen
                  ? <ChevronUp size={14} className="flex-shrink-0 text-slate-400" />
                  : <ChevronDown size={14} className="flex-shrink-0 text-slate-400" />
                }
              </button>

              {panelOpen && (
                <div className="ml-3 pl-3 border-l-2 border-brand-200 dark:border-brand-800 space-y-1 mt-1">
                  {/* Panel 2: White React Admin (current) */}
                  <a
                    href={REACT_ADMIN_URL}
                    className={cn(
                      'flex items-center gap-2 px-3 py-2 rounded-lg text-xs font-semibold transition-colors',
                      'bg-brand-50 dark:bg-brand-900/20 text-brand-700 dark:text-brand-300',
                      'border border-brand-200 dark:border-brand-700',
                    )}
                    title="Phiên bảng hiện tại (React – Giao diện trắng)"
                  >
                    <Monitor size={14} className="flex-shrink-0" />
                    <span className="flex-1 truncate">Phiên bảng React</span>
                    <span className="bg-brand-600 text-white text-[10px] px-1.5 py-0.5 rounded-full font-bold">ĐANG DÙNG</span>
                  </a>

                  {/* Panel 1: Green JSP Admin */}
                  <a
                    href={JSP_ADMIN_URL}
                    target="_blank"
                    rel="noopener noreferrer"
                    className={cn(
                      'flex items-center gap-2 px-3 py-2 rounded-lg text-xs font-semibold transition-colors',
                      'text-slate-600 dark:text-slate-300 hover:text-slate-900 dark:hover:text-white',
                      'hover:bg-slate-100 dark:hover:bg-slate-800',
                      'border border-slate-200 dark:border-slate-700',
                    )}
                    title="Phiên bảng JSP APEX 4.0 (Giao diện xanh tối)"
                  >
                    <div className="w-3.5 h-3.5 rounded-sm bg-emerald-600 flex-shrink-0 flex items-center justify-center">
                      <span className="text-white text-[8px] font-bold">A</span>
                    </div>
                    <span className="flex-1 truncate">Phiên bảng APEX 4.0</span>
                    <ExternalLink size={11} className="flex-shrink-0 text-slate-400" />
                  </a>
                </div>
              )}
            </>
          )}

          {/* Collapsed: just show a panel switch icon */}
          {sidebarCollapsed && (
            <a
              href={JSP_ADMIN_URL}
              target="_blank"
              rel="noopener noreferrer"
              title="Phiên bảng APEX 4.0 (Giao diện xanh tối)"
              className="sidebar-link justify-center px-2 mt-2"
            >
              <Shield size={18} className="sidebar-icon flex-shrink-0 text-brand-500" />
            </a>
          )}
        </nav>

        {/* Bottom */}
        <div className="border-t border-slate-200 dark:border-slate-800 p-3 space-y-1">
          {!sidebarCollapsed && (
            <div className="flex items-center gap-3 px-3 py-2 mb-2">
              <div className="w-8 h-8 rounded-lg bg-brand-100 dark:bg-brand-900/30 flex items-center justify-center text-brand-600 dark:text-brand-400 font-bold text-sm flex-shrink-0">
                QT
              </div>
              <div className="min-w-0">
                <p className="text-xs font-semibold text-slate-900 dark:text-white truncate">Quản Trị Viên</p>
                <p className="text-xs text-slate-500 dark:text-slate-400 truncate">Admin</p>
              </div>
            </div>
          )}
          <button
            onClick={handleLogout}
            title={sidebarCollapsed ? 'Đăng xuất' : undefined}
            className={cn(
              'sidebar-link w-full text-red-500 hover:text-red-600 hover:bg-red-50 dark:hover:bg-red-900/20',
              sidebarCollapsed && 'justify-center px-2'
            )}
          >
            <LogOut size={16} className="flex-shrink-0" />
            {!sidebarCollapsed && <span>Đăng xuất</span>}
          </button>
          <button
            onClick={toggleSidebar}
            className={cn(
              'sidebar-link w-full hidden lg:flex',
              sidebarCollapsed && 'justify-center px-2'
            )}
          >
            {sidebarCollapsed
              ? <ChevronRight size={16} />
              : <><ChevronLeft size={16} /><span>Thu gọn</span></>
            }
          </button>
        </div>
      </aside>
    </>
  );
}
