import React from 'react';
import { Outlet } from 'react-router-dom';
import { Sidebar } from './Sidebar';
import { Header } from './Header';
import { ToastContainer } from '../common/Toast';
import { useStore } from '@/store/useStore';
import { cn } from '@/lib/utils';

export const Layout: React.FC = () => {
  const { isSidebarCollapsed } = useStore();

  return (
    <div className="min-h-screen bg-slate-50 dark:bg-slate-950 text-slate-900 dark:text-slate-100 flex flex-col transition-colors selection:bg-brand-500 selection:text-white">
      {/* Sidebar Navigation */}
      <Sidebar />

      {/* Main App Content Area */}
      <div
        className={cn(
          'flex flex-col flex-1 min-h-screen transition-all duration-300 ease-in-out',
          isSidebarCollapsed ? 'lg:pl-20' : 'lg:pl-64'
        )}
      >
        {/* Top Navbar */}
        <Header />

        {/* Dynamic Page Router View */}
        <main className="flex-1 p-4 sm:p-6 lg:p-8 max-w-[1600px] w-full mx-auto">
          <Outlet />
        </main>
      </div>

      {/* Global Interactive Notification Toasts */}
      <ToastContainer />
    </div>
  );
};
