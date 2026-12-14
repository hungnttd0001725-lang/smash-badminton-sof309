import React, { useState, useEffect, useMemo } from 'react';
import {
  MessageSquare, Search, Mail, Send, CheckCheck, Clock,
  User, RefreshCw, Eye, Trash2, ArrowLeft
} from 'lucide-react';
import { useMessageStore } from '../store';
import { useUIStore } from '../store/useUIStore';
import type { Message } from '../types/index';
import { formatDateTime } from '../lib/utils';
import { Badge } from '../components/common';

export default function Messages() {
  const { messages, loading, error, fetchMessages, markRead, markUnread } = useMessageStore();
  const { addToast } = useUIStore();

  const [search, setSearch] = useState('');
  const [filter, setFilter] = useState<'all' | 'unread' | 'read'>('all');
  const [selectedId, setSelectedId] = useState<number | null>(null);
  const [replyText, setReplyText] = useState('');

  useEffect(() => {
    fetchMessages();
  }, [fetchMessages]);

  useEffect(() => {
    if (messages.length > 0 && selectedId === null) {
      setSelectedId(messages[0].id);
    }
  }, [messages, selectedId]);

  const filteredMessages = useMemo(() => {
    return messages.filter((m) => {
      const matchFilter =
        filter === 'all' ? true : filter === 'unread' ? m.status === 'unread' : m.status === 'read';
      const matchSearch =
        m.from.toLowerCase().includes(search.toLowerCase()) ||
        m.email.toLowerCase().includes(search.toLowerCase()) ||
        m.subject.toLowerCase().includes(search.toLowerCase()) ||
        m.body.toLowerCase().includes(search.toLowerCase());
      return matchFilter && matchSearch;
    });
  }, [messages, filter, search]);

  const activeMessage = messages.find((m) => m.id === selectedId) || null;
  const unreadCount = messages.filter((m) => m.status === 'unread').length;

  const handleSelectMessage = (msg: Message) => {
    setSelectedId(msg.id);
    if (msg.status === 'unread') {
      markRead(msg.id);
    }
  };

  const handleSendReply = (e: React.FormEvent) => {
    e.preventDefault();
    if (!replyText.trim()) return;

    addToast({
      type: 'success',
      title: 'Đã gửi phản hồi',
      message: `Đã gửi email phản hồi tới ${activeMessage?.email}`,
    });
    setReplyText('');
  };

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h2 className="text-xl font-bold text-slate-900 dark:text-white flex items-center gap-2">
            Hòm thư & Tin nhắn Khách hàng
            {unreadCount > 0 && (
              <span className="badge bg-red-100 text-red-700 dark:bg-red-900/30 dark:text-red-400">
                {unreadCount} chưa đọc
              </span>
            )}
          </h2>
          <p className="text-xs text-slate-500 dark:text-slate-400">
            Tiếp nhận câu hỏi, tư vấn vợt, bảo hành và khiếu nại từ khách hàng
          </p>
        </div>
        <button
          onClick={() => fetchMessages()}
          className="btn-secondary py-2 px-3 text-xs self-start sm:self-auto"
        >
          <RefreshCw size={14} className={loading ? 'animate-spin' : ''} /> Làm mới
        </button>
      </div>

      {/* Main 2-Column Split: Message List & Detail View */}
      <div className="grid grid-cols-1 lg:grid-cols-12 gap-6 min-h-[580px]">
        {/* Left column: List (5 cols) */}
        <div className="lg:col-span-5 card flex flex-col overflow-hidden">
          {/* Search & Tabs */}
          <div className="p-4 border-b border-slate-200 dark:border-slate-800 space-y-3">
            <div className="relative">
              <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={15} />
              <input
                type="text"
                value={search}
                onChange={(e) => setSearch(e.target.value)}
                placeholder="Tìm tin nhắn, khách gửi..."
                className="input pl-9 text-xs"
              />
            </div>
            <div className="flex gap-2">
              <button
                onClick={() => setFilter('all')}
                className={`flex-1 py-1.5 text-xs font-semibold rounded-lg transition-colors ${
                  filter === 'all'
                    ? 'bg-brand-600 text-white shadow-soft'
                    : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400'
                }`}
              >
                Tất cả ({messages.length})
              </button>
              <button
                onClick={() => setFilter('unread')}
                className={`flex-1 py-1.5 text-xs font-semibold rounded-lg transition-colors ${
                  filter === 'unread'
                    ? 'bg-brand-600 text-white shadow-soft'
                    : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400'
                }`}
              >
                Chưa đọc ({unreadCount})
              </button>
              <button
                onClick={() => setFilter('read')}
                className={`flex-1 py-1.5 text-xs font-semibold rounded-lg transition-colors ${
                  filter === 'read'
                    ? 'bg-brand-600 text-white shadow-soft'
                    : 'bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-400'
                }`}
              >
                Đã xem
              </button>
            </div>
          </div>

          {/* List items */}
          <div className="flex-1 overflow-y-auto divide-y divide-slate-100 dark:divide-slate-800">
            {error ? (
              <div className="p-8 text-center">
                <div className="flex flex-col items-center gap-3">
                  <div className="w-10 h-10 rounded-full bg-red-100 dark:bg-red-950/40 flex items-center justify-center text-red-500">
                    <Mail size={18} />
                  </div>
                  <p className="text-xs font-semibold text-red-600 dark:text-red-400">Không kết nối được máy chủ</p>
                  <p className="text-[11px] text-slate-400 leading-relaxed">Tin nhắn được lấy từ bảng LIEN_HE trong SQL.<br/>Kiểm tra Java backend tại localhost:8080.</p>
                  <button onClick={() => fetchMessages()} className="btn-secondary py-1 px-3 text-[11px] mt-1">Thử lại</button>
                </div>
              </div>
            ) : filteredMessages.length === 0 ? (
              <div className="p-8 text-center">
                <div className="flex flex-col items-center gap-3">
                  <div className="w-10 h-10 rounded-full bg-slate-100 dark:bg-slate-800 flex items-center justify-center text-slate-400">
                    <MessageSquare size={18} />
                  </div>
                  <p className="text-xs font-semibold text-slate-600 dark:text-slate-300">Chưa có tin nhắn nào</p>
                  <p className="text-[11px] text-slate-400 leading-relaxed">Tin nhắn sẽ xuất hiện khi khách<br/>gửi form liên hệ trên website.</p>
                </div>
              </div>
            ) : (
              filteredMessages.map((msg) => {
                const isSelected = msg.id === selectedId;
                const isUnread = msg.status === 'unread';

                return (
                  <div
                    key={msg.id}
                    onClick={() => handleSelectMessage(msg)}
                    className={`p-4 cursor-pointer transition-colors ${
                      isSelected
                        ? 'bg-brand-50/70 dark:bg-brand-950/30 border-l-4 border-brand-600'
                        : isUnread
                        ? 'bg-white dark:bg-slate-900 font-semibold'
                        : 'bg-white dark:bg-slate-900/60 opacity-80 hover:opacity-100 hover:bg-slate-50 dark:hover:bg-slate-800/40'
                    }`}
                  >
                    <div className="flex items-center justify-between mb-1">
                      <div className="flex items-center gap-2">
                        {isUnread && (
                          <span className="w-2 h-2 rounded-full bg-brand-600 flex-shrink-0" />
                        )}
                        <span className="text-xs font-bold text-slate-900 dark:text-white truncate">
                          {msg.from}
                        </span>
                      </div>
                      <span className="text-[10px] text-slate-400">
                        {formatDateTime(msg.createdAt)}
                      </span>
                    </div>
                    <p className="text-xs font-medium text-slate-800 dark:text-slate-200 truncate">
                      {msg.subject}
                    </p>
                    <p className="text-[11px] text-slate-500 dark:text-slate-400 line-clamp-1 mt-0.5">
                      {msg.body}
                    </p>
                  </div>
                );
              })
            )}
          </div>
        </div>

        {/* Right column: Message Detail & Reply (7 cols) */}
        <div className="lg:col-span-7 card flex flex-col overflow-hidden">
          {activeMessage ? (
            <>
              {/* Header */}
              <div className="p-5 border-b border-slate-200 dark:border-slate-800 flex items-start justify-between gap-4">
                <div>
                  <h3 className="text-base font-bold text-slate-900 dark:text-white leading-snug">
                    {activeMessage.subject}
                  </h3>
                  <div className="flex items-center gap-2 mt-1.5 text-xs text-slate-500">
                    <User size={13} className="text-brand-600" />
                    <span className="font-semibold text-slate-800 dark:text-slate-200">{activeMessage.from}</span>
                    <span>&lt;{activeMessage.email}&gt;</span>
                  </div>
                  <p className="text-[11px] text-slate-400 mt-1">
                    Gửi lúc: {formatDateTime(activeMessage.createdAt)}
                  </p>
                </div>

                <div className="flex items-center gap-2 flex-shrink-0">
                  {activeMessage.status === 'read' ? (
                    <button
                      onClick={() => markUnread(activeMessage.id)}
                      className="btn-secondary py-1 px-2.5 text-xs"
                    >
                      Đánh dấu chưa đọc
                    </button>
                  ) : (
                    <button
                      onClick={() => markRead(activeMessage.id)}
                      className="btn-secondary py-1 px-2.5 text-xs"
                    >
                      Đánh dấu đã đọc
                    </button>
                  )}
                </div>
              </div>

              {/* Message Content */}
              <div className="p-6 flex-1 overflow-y-auto">
                <div className="prose dark:prose-invert max-w-none text-xs text-slate-700 dark:text-slate-300 leading-relaxed whitespace-pre-line bg-slate-50 dark:bg-slate-800/40 p-4 rounded-xl border border-slate-100 dark:border-slate-800">
                  {activeMessage.body}
                </div>
              </div>

              {/* Reply Box */}
              <form onSubmit={handleSendReply} className="p-4 border-t border-slate-200 dark:border-slate-800 bg-slate-50/50 dark:bg-slate-900/50 space-y-3">
                <div className="flex items-center justify-between text-xs text-slate-500">
                  <span className="font-semibold text-slate-700 dark:text-slate-300">
                    Phản hồi nhanh tới: {activeMessage.email}
                  </span>
                </div>
                <textarea
                  rows={3}
                  value={replyText}
                  onChange={(e) => setReplyText(e.target.value)}
                  placeholder="Nhập nội dung phản hồi khách hàng..."
                  className="input text-xs"
                />
                <div className="flex justify-end">
                  <button
                    type="submit"
                    className="btn-primary py-2 px-4 text-xs font-semibold flex items-center gap-1.5"
                  >
                    <Send size={14} /> Gửi phản hồi
                  </button>
                </div>
              </form>
            </>
          ) : (
            <div className="flex-1 flex flex-col items-center justify-center p-8 text-center text-slate-400">
              <Mail size={40} className="stroke-1 mb-2" />
              <p className="text-xs">Chọn một tin nhắn bên trái để xem nội dung</p>
            </div>
          )}
        </div>
      </div>
    </div>
  );
}
