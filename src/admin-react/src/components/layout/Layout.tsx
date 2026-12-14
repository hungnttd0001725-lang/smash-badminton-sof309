import React, { useEffect } from 'react';
import { Outlet } from 'react-router-dom';
import { Sidebar } from './Sidebar';
import { Header } from './Header';
import { ToastContainer } from '../common/Toast';
import { useUIStore } from '../../store/useUIStore';
import { cn } from '../../lib/utils';

export function Layout() {
  const { sidebarCollapsed, theme } = useUIStore();

  // Apply theme on mount
  useEffect(() => {
    if (theme === 'dark') {
      document.documentElement.classList.add('dark');
    } else {
      document.documentElement.classList.remove('dark');
    }
  }, [theme]);

  return (
    <div className="min-h-screen bg-slate-50 dark:bg-slate-950 w-full max-w-none">
      <Sidebar />
      <div className={cn(
        'transition-all duration-300 w-full max-w-none',
        sidebarCollapsed ? 'lg:pl-[72px]' : 'lg:pl-[260px]'
      )}>
        <Header />
        <main className="pt-16 min-h-screen w-full max-w-none">
          <div className="p-4 md:p-6 lg:p-8 w-full max-w-none animate-in">
            <Outlet />
          </div>
        </main>
      </div>
      <ToastContainer />
    </div>
  );
}
