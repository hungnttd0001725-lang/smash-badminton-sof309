import React, { useState, useMemo } from 'react';
import { useStore, StringingTicket } from '@/store/useStore';
import { formatCurrency, formatDate } from '@/lib/utils';
import { Badge } from '@/components/common/Badge';
import { Modal } from '@/components/common/Modal';
import { Pagination } from '@/components/common/Pagination';
import {
  Search,
  Wrench,
  UserCheck,
  CheckCircle2,
  Clock,
  Printer,
  ChevronRight,
  ShieldCheck,
  Info,
  Calendar,
  Sparkles,
  Zap,
} from 'lucide-react';

const TECHNICIANS = [
  'Nguyễn Văn Thợ Đan (Trưởng bộ phận)',
  'Trần Kỹ Thuật (Chuyên viên Victor)',
  'Lê Căng Vợt Pro (Chuyên gia Yonex)',
  'Phạm Master Stringer (Kỹ thuật viên 10 năm)',
  'Chờ Admin phân công',
];

export const Stringing: React.FC = () => {
  const { stringingTickets, updateStringingStatus, assignStringingTechnician, addToast } = useStore();

  const [searchTerm, setSearchTerm] = useState('');
  const [selectedStatus, setSelectedStatus] = useState<string>('all');
  const [selectedTech, setSelectedTech] = useState<string>('all');
  const [currentPage, setCurrentPage] = useState(1);
  const itemsPerPage = 6;

  // Selected ticket for assign / detail
  const [selectedTicket, setSelectedTicket] = useState<StringingTicket | null>(null);
  const [isAssignModalOpen, setIsAssignModalOpen] = useState(false);
  const [chosenTech, setChosenTech] = useState('');

  // Filtered tickets
  const filteredTickets = useMemo(() => {
    return stringingTickets.filter((ticket: StringingTicket) => {
      const matchesSearch =
        ticket.id.toLowerCase().includes(searchTerm.toLowerCase()) ||
        ticket.customerName.toLowerCase().includes(searchTerm.toLowerCase()) ||
        ticket.racketName.toLowerCase().includes(searchTerm.toLowerCase()) ||
        ticket.phone.includes(searchTerm);
      const matchesStatus =
        selectedStatus === 'all' || ticket.status === selectedStatus;
      const matchesTech =
        selectedTech === 'all' || ticket.technician === selectedTech;
      return matchesSearch && matchesStatus && matchesTech;
    });
  }, [stringingTickets, searchTerm, selectedStatus, selectedTech]);

  // Paginated tickets
  const totalPages = Math.ceil(filteredTickets.length / itemsPerPage);
  const paginatedTickets = useMemo(() => {
    const start = (currentPage - 1) * itemsPerPage;
    return filteredTickets.slice(start, start + itemsPerPage);
  }, [filteredTickets, currentPage]);

  const handleOpenAssignModal = (ticket: StringingTicket) => {
    setSelectedTicket(ticket);
    setChosenTech(ticket.technician || TECHNICIANS[0]);
    setIsAssignModalOpen(true);
  };

  const handleSaveTechnician = () => {
    if (!selectedTicket) return;
    assignStringingTechnician(selectedTicket.id, chosenTech);
    addToast('Phân công thành công', `Đã chỉ định "${chosenTech}" cho phiếu #${selectedTicket.id}`, 'success');
    setIsAssignModalOpen(false);
  };

  const handleAdvanceStatus = (ticket: StringingTicket) => {
    let nextStatus: StringingTicket['status'];
    if (ticket.status === 'PENDING') nextStatus = 'DANG_DAN';
    else if (ticket.status === 'DANG_DAN') nextStatus = 'HOAN_THANH';
    else if (ticket.status === 'HOAN_THANH') nextStatus = 'DA_TRA_KHACH';
    else return;

    updateStringingStatus(ticket.id, nextStatus);
    addToast('Cập nhật tiến độ', `Phiếu #${ticket.id} đã chuyển sang "${getStatusText(nextStatus)}"`, 'info');
  };

  const getStatusText = (status: StringingTicket['status']) => {
    switch (status) {
      case 'PENDING': return 'Chờ tiếp nhận';
      case 'DANG_DAN': return 'Đang đan trên máy';
      case 'HOAN_THANH': return 'Đã đan xong (Chờ khách)';
      case 'DA_TRA_KHACH': return 'Đã giao trả khách';
      default: return status;
    }
  };

  const getStatusBadge = (status: StringingTicket['status']) => {
    switch (status) {
      case 'PENDING':
        return <Badge variant="warning" dot>Chờ tiếp nhận</Badge>;
      case 'DANG_DAN':
        return <Badge variant="brand" dot>Đang đan trên máy</Badge>;
      case 'HOAN_THANH':
        return <Badge variant="info" dot>Đã đan xong</Badge>;
      case 'DA_TRA_KHACH':
        return <Badge variant="success" dot>Đã trả khách</Badge>;
      default:
        return <Badge variant="neutral">{status}</Badge>;
    }
  };

  // Stats
  const stats = useMemo(() => {
    const total = stringingTickets.length;
    const pending = stringingTickets.filter((t: StringingTicket) => t.status === 'PENDING').length;
    const inProgress = stringingTickets.filter((t: StringingTicket) => t.status === 'DANG_DAN').length;
    const completed = stringingTickets.filter((t: StringingTicket) => t.status === 'HOAN_THANH' || t.status === 'DA_TRA_KHACH').length;
    const totalRevenue = stringingTickets.reduce((sum: number, t: StringingTicket) => sum + t.price, 0);

    return { total, pending, inProgress, completed, totalRevenue };
  }, [stringingTickets]);

  const handlePrintTag = (ticket: StringingTicket) => {
    window.print();
  };

  return (
    <div className="space-y-6 animate-in fade-in duration-300">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center sm:justify-between gap-4">
        <div>
          <div className="flex items-center gap-2">
            <h1 className="text-2xl font-extrabold text-slate-900 dark:text-white tracking-tight">
              Quản lý Dịch Vụ Đan Vợt & Kỹ Thuật Viên
            </h1>
            <span className="px-2 py-0.5 rounded-full text-[10px] font-bold bg-brand-100 text-brand-700 dark:bg-brand-950 dark:text-brand-300">
              Chuyên Nghiệp
            </span>
          </div>
          <p className="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-1">
            Điều phối thợ đan, giám sát máy căng điện tử và quản lý tiến độ từng cây vợt cho khách hàng
          </p>
        </div>
      </div>

      {/* Info Banner: Clarifying Stringing Roles */}
      <div className="p-4 rounded-2xl bg-gradient-to-r from-emerald-500/10 via-brand-500/10 to-teal-500/10 border border-emerald-500/20 text-slate-700 dark:text-slate-200">
        <div className="flex items-start gap-3">
          <div className="w-8 h-8 rounded-xl bg-emerald-500 text-white flex items-center justify-center shrink-0 shadow-sm mt-0.5">
            <ShieldCheck className="w-4 h-4" />
          </div>
          <div className="text-xs space-y-1">
            <div className="font-bold text-slate-900 dark:text-white text-sm">
              Cơ chế Phân Quyền & Kỹ Thuật Viên Đan Vợt
            </div>
            <p className="text-slate-600 dark:text-slate-300 leading-relaxed">
              <strong>Ai là người đan vợt?</strong> Tài khoản Quản trị viên (Admin) duy nhất nắm quyền tiếp nhận và phân công công việc cho các thợ căng cước chuyên nghiệp (như <em>Nguyễn Văn Thợ Đan</em>, <em>Trần Kỹ Thuật</em>). Khách hàng sẽ thấy trực tiếp tên kỹ thuật viên chịu trách nhiệm trên bảng điện tử thời gian thực của họ.
            </p>
          </div>
        </div>
      </div>

      {/* KPI Counters */}
      <div className="grid grid-cols-2 sm:grid-cols-4 gap-3 sm:gap-4">
        <div className="p-4 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
          <div className="text-xs text-slate-400 font-medium">Tổng số phiếu</div>
          <div className="text-xl font-extrabold text-slate-900 dark:text-white mt-1">
            {stats.total}
          </div>
        </div>
        <div className="p-4 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
          <div className="text-xs text-amber-600 font-medium">Chờ phân công</div>
          <div className="text-xl font-extrabold text-amber-600 mt-1">
            {stats.pending}
          </div>
        </div>
        <div className="p-4 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
          <div className="text-xs text-brand-600 font-medium">Đang trên máy căng</div>
          <div className="text-xl font-extrabold text-brand-600 mt-1">
            {stats.inProgress}
          </div>
        </div>
        <div className="p-4 rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 shadow-xs">
          <div className="text-xs text-emerald-600 font-medium">Doanh thu đan cước</div>
          <div className="text-xl font-extrabold text-emerald-600 mt-1">
            {formatCurrency(stats.totalRevenue)}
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
              placeholder="Tìm theo mã phiếu, tên khách, loại vợt..."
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
              <option value="all">Tất cả giai đoạn</option>
              <option value="PENDING">Chờ tiếp nhận</option>
              <option value="DANG_DAN">Đang đan trên máy</option>
              <option value="HOAN_THANH">Đã đan xong</option>
              <option value="DA_TRA_KHACH">Đã trả khách</option>
            </select>

            <select
              value={selectedTech}
              onChange={(e) => {
                setSelectedTech(e.target.value);
                setCurrentPage(1);
              }}
              className="py-2 px-3 rounded-card text-xs font-medium bg-slate-50 dark:bg-slate-800/60 border border-slate-200 dark:border-slate-700 text-slate-700 dark:text-slate-300 outline-none focus:border-brand-500"
            >
              <option value="all">Tất cả thợ đan</option>
              {TECHNICIANS.map((tech) => (
                <option key={tech} value={tech}>
                  {tech}
                </option>
              ))}
            </select>
          </div>
        </div>
      </div>

      {/* Stringing Tickets Cards Grid */}
      <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
        {paginatedTickets.map((ticket: StringingTicket) => (
          <div
            key={ticket.id}
            className="rounded-2xl bg-white dark:bg-slate-900 border border-slate-200/80 dark:border-slate-800 p-5 shadow-xs hover:border-brand-500/50 hover:shadow-md transition-all flex flex-col justify-between"
          >
            <div>
              {/* Card Header */}
              <div className="flex items-center justify-between gap-2 border-b border-slate-100 dark:border-slate-800 pb-3 mb-3">
                <div className="flex items-center gap-2">
                  <div className="w-8 h-8 rounded-xl bg-brand-50 dark:bg-brand-950/50 text-brand-600 dark:text-brand-400 flex items-center justify-center font-bold text-xs">
                    #{ticket.id}
                  </div>
                  <div>
                    <div className="font-bold text-slate-900 dark:text-white text-xs">
                      {ticket.customerName}
                    </div>
                    <div className="text-[11px] text-slate-400">{ticket.phone}</div>
                  </div>
                </div>
                <div>{getStatusBadge(ticket.status)}</div>
              </div>

              {/* Racket & Tension Specs */}
              <div className="space-y-2.5 text-xs">
                <div className="flex items-start justify-between">
                  <span className="text-slate-400">Vợt thi đấu:</span>
                  <span className="font-bold text-slate-800 dark:text-white text-right">
                    {ticket.racketName}
                  </span>
                </div>

                <div className="flex items-center justify-between">
                  <span className="text-slate-400">Loại cước:</span>
                  <span className="font-semibold text-brand-600 dark:text-brand-400">
                    {ticket.stringType}
                  </span>
                </div>

                <div className="flex items-center justify-between">
                  <span className="text-slate-400">Mức căng:</span>
                  <span className="px-2 py-0.5 rounded-md font-mono font-bold bg-amber-50 dark:bg-amber-950/40 text-amber-700 dark:text-amber-300 text-[11px]">
                    {ticket.tension}
                  </span>
                </div>

                <div className="flex items-center justify-between">
                  <span className="text-slate-400">Kiểu đan:</span>
                  <span className="font-medium text-slate-700 dark:text-slate-300">
                    {ticket.pattern}
                  </span>
                </div>

                {/* Assigned Technician Box */}
                <div className="p-2.5 rounded-xl bg-slate-50 dark:bg-slate-800/60 border border-slate-200/80 dark:border-slate-700/80 mt-3">
                  <div className="text-[10px] uppercase font-bold text-slate-400 flex items-center justify-between">
                    <span>Thợ đan phụ trách</span>
                    <button
                      onClick={() => handleOpenAssignModal(ticket)}
                      className="text-brand-600 hover:text-brand-700 font-semibold lowercase text-[11px]"
                    >
                      đổi thợ
                    </button>
                  </div>
                  <div className="mt-1 flex items-center gap-1.5 font-semibold text-slate-800 dark:text-white">
                    <UserCheck className="w-3.5 h-3.5 text-brand-600" />
                    <span className="truncate">{ticket.technician || 'Chưa chỉ định'}</span>
                  </div>
                </div>

                {/* Timestamp & Cost */}
                <div className="flex items-center justify-between pt-2 text-[11px] text-slate-400">
                  <div className="flex items-center gap-1">
                    <Clock className="w-3 h-3" />
                    <span>{formatDate(ticket.createdAt)}</span>
                  </div>
                  <div className="font-extrabold text-slate-900 dark:text-white text-xs">
                    {formatCurrency(ticket.price)}
                  </div>
                </div>
              </div>
            </div>

            {/* Card Action Buttons */}
            <div className="pt-4 border-t border-slate-100 dark:border-slate-800 mt-4 flex items-center gap-2">
              <button
                type="button"
                onClick={() => handlePrintTag(ticket)}
                className="p-2 rounded-xl border border-slate-200 dark:border-slate-700 hover:bg-slate-50 dark:hover:bg-slate-800 text-slate-600 dark:text-slate-400 transition-colors"
                title="In tem dán cán vợt"
              >
                <Printer className="w-4 h-4" />
              </button>

              {ticket.status !== 'DA_TRA_KHACH' ? (
                <button
                  type="button"
                  onClick={() => handleAdvanceStatus(ticket)}
                  className="flex-1 py-2 px-3 rounded-xl bg-brand-600 hover:bg-brand-700 text-white font-semibold text-xs transition-colors flex items-center justify-center gap-1.5 shadow-sm"
                >
                  <span>Chuyển bước kế tiếp</span>
                  <ChevronRight className="w-3.5 h-3.5" />
                </button>
              ) : (
                <div className="flex-1 py-2 text-center text-xs font-semibold text-emerald-600 bg-emerald-50 dark:bg-emerald-950/40 rounded-xl">
                  Đã bàn giao xong
                </div>
              )}
            </div>
          </div>
        ))}

        {paginatedTickets.length === 0 && (
          <div className="col-span-full py-12 text-center text-slate-400 bg-white dark:bg-slate-900 rounded-2xl border border-slate-200 dark:border-slate-800">
            Không tìm thấy phiếu đan vợt nào phù hợp với bộ lọc hiện tại.
          </div>
        )}
      </div>

      {/* Pagination */}
      <Pagination
        currentPage={currentPage}
        totalPages={totalPages}
        onPageChange={setCurrentPage}
        totalItems={filteredTickets.length}
        itemsPerPage={itemsPerPage}
      />

      {/* Assign Technician Modal */}
      {selectedTicket && (
        <Modal
          isOpen={isAssignModalOpen}
          onClose={() => setIsAssignModalOpen(false)}
          title={`Phân Công Thợ Đan - Phiếu #${selectedTicket.id}`}
          description={`Khách hàng: ${selectedTicket.customerName} | Cây vợt: ${selectedTicket.racketName}`}
          footer={
            <>
              <button
                type="button"
                onClick={() => setIsAssignModalOpen(false)}
                className="px-4 py-2 text-xs font-semibold text-slate-700 dark:text-slate-300 hover:bg-slate-100 dark:hover:bg-slate-800 rounded-lg transition-colors"
              >
                Hủy
              </button>
              <button
                type="button"
                onClick={handleSaveTechnician}
                className="px-4 py-2 text-xs font-semibold bg-brand-600 hover:bg-brand-700 text-white rounded-lg shadow-sm transition-colors"
              >
                Xác nhận phân công
              </button>
            </>
          }
        >
          <div className="space-y-4 text-xs">
            <div>
              <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1.5">
                Chọn Kỹ thuật viên chịu trách nhiệm:
              </label>
              <select
                value={chosenTech}
                onChange={(e) => setChosenTech(e.target.value)}
                className="w-full py-2.5 px-3 rounded-lg border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-800 text-slate-900 dark:text-white font-medium outline-none focus:border-brand-500"
              >
                {TECHNICIANS.map((tech) => (
                  <option key={tech} value={tech}>
                    {tech}
                  </option>
                ))}
              </select>
            </div>

            <div className="p-3 rounded-xl bg-slate-50 dark:bg-slate-800/60 border border-slate-200/80 dark:border-slate-700 text-slate-600 dark:text-slate-400 space-y-1">
              <div className="font-semibold text-slate-800 dark:text-white">Thông số kỹ thuật:</div>
              <div>Cước: <strong className="text-brand-600">{selectedTicket.stringType}</strong></div>
              <div>Lực căng: <strong className="text-amber-600">{selectedTicket.tension}</strong></div>
              <div>Kiểu đan: <strong>{selectedTicket.pattern}</strong></div>
            </div>
          </div>
        </Modal>
      )}
    </div>
  );
};
