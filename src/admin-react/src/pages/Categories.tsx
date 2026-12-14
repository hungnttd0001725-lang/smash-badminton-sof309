import React, { useState, useEffect } from 'react';
import {
  Plus, Search, Edit2, Trash2, Grid3X3, Package, AlertCircle,
  FolderTree, ExternalLink, RefreshCw
} from 'lucide-react';
import { useCategoryStore } from '../store/useCategoryStore';
import { useProductStore } from '../store/useProductStore';
import { useUIStore } from '../store/useUIStore';
import type { Category } from '../types/category';
import { slugify, formatDate } from '../lib/utils';
import { Modal, ConfirmDialog, Badge } from '../components/common';

export default function Categories() {
  const { categories, loading, fetchCategories, addCategory, updateCategory, deleteCategory } = useCategoryStore();
  const { products, fetchProducts } = useProductStore();
  const { addToast } = useUIStore();

  const [search, setSearch] = useState('');
  const [modalOpen, setModalOpen] = useState(false);
  const [editingCategory, setEditingCategory] = useState<Category | null>(null);
  const [deleteTarget, setDeleteTarget] = useState<Category | null>(null);

  const [formData, setFormData] = useState({
    name: '',
    slug: '',
    description: '',
  });

  useEffect(() => {
    fetchCategories();
    fetchProducts();
  }, [fetchCategories, fetchProducts]);

  // Compute live product count per category
  const categoriesWithCounts = categories.map((cat) => {
    const count = products.filter((p) => p.category === cat.name || p.categoryId === cat.id).length;
    return {
      ...cat,
      productCount: Math.max(cat.productCount, count),
    };
  });

  const handleOpenAdd = () => {
    setEditingCategory(null);
    setFormData({ name: '', slug: '', description: '' });
    setModalOpen(true);
  };

  const handleOpenEdit = (c: Category) => {
    setEditingCategory(c);
    setFormData({
      name: c.name,
      slug: c.slug,
      description: c.description || '',
    });
    setModalOpen(true);
  };

  const handleNameChange = (name: string) => {
    setFormData({
      ...formData,
      name,
      slug: slugify(name),
    });
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!formData.name.trim()) {
      addToast({ type: 'warning', title: 'Thiếu thông tin', message: 'Vui lòng nhập tên danh mục' });
      return;
    }

    try {
      if (editingCategory) {
        await updateCategory(editingCategory.id, {
          name: formData.name,
          slug: formData.slug || slugify(formData.name),
          description: formData.description,
        });
        addToast({ type: 'success', title: 'Thành công', message: `Đã cập nhật danh mục "${formData.name}"` });
      } else {
        await addCategory({
          name: formData.name,
          slug: formData.slug || slugify(formData.name),
          description: formData.description,
        });
        addToast({ type: 'success', title: 'Thành công', message: `Đã tạo mới danh mục "${formData.name}"` });
      }
      setModalOpen(false);
    } catch (err: any) {
      addToast({ type: 'error', title: 'Lỗi', message: err.message || 'Không thể lưu danh mục' });
    }
  };

  const handleConfirmDelete = async () => {
    if (!deleteTarget) return;
    const res = await deleteCategory(deleteTarget.id);
    if (res.success) {
      addToast({ type: 'success', title: 'Thành công', message: res.message });
    } else {
      addToast({ type: 'error', title: 'Không thể xóa', message: res.message });
    }
    setDeleteTarget(null);
  };

  const filteredCategories = categoriesWithCounts.filter((c) =>
    c.name.toLowerCase().includes(search.toLowerCase()) ||
    c.description.toLowerCase().includes(search.toLowerCase()) ||
    c.slug.toLowerCase().includes(search.toLowerCase())
  );

  const totalProducts = categoriesWithCounts.reduce((acc, cur) => acc + cur.productCount, 0);

  return (
    <div className="space-y-6">
      {/* Header */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h2 className="text-xl font-bold text-slate-900 dark:text-white">
            Danh mục Sản phẩm
          </h2>
          <p className="text-xs text-slate-500 dark:text-slate-400">
            Quản lý nhóm phân loại thiết bị cầu lông: Vợt, Cầu, Giày, Quần áo, Phụ kiện...
          </p>
        </div>
        <div className="flex items-center gap-2">
          <button
            onClick={() => fetchCategories()}
            className="btn-secondary py-2 px-3 text-xs"
          >
            <RefreshCw size={14} className={loading ? 'animate-spin' : ''} /> Làm mới
          </button>
          <button
            onClick={handleOpenAdd}
            className="btn-primary py-2 px-4 text-xs font-semibold flex items-center gap-1.5"
          >
            <Plus size={16} /> Thêm danh mục
          </button>
        </div>
      </div>

      {/* KPI Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-3 gap-4">
        <div className="card p-4 border border-slate-200/80 dark:border-slate-800">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-slate-500 dark:text-slate-400">Tổng danh mục</span>
            <div className="w-8 h-8 rounded-lg bg-emerald-100 dark:bg-emerald-950/40 text-emerald-600 flex items-center justify-center">
              <Grid3X3 size={16} />
            </div>
          </div>
          <div className="text-2xl font-bold text-slate-900 dark:text-white mt-2">
            {categories.length}
          </div>
        </div>

        <div className="card p-4 border border-slate-200/80 dark:border-slate-800">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-slate-500 dark:text-slate-400">Sản phẩm phân loại</span>
            <div className="w-8 h-8 rounded-lg bg-blue-100 dark:bg-blue-950/40 text-blue-600 flex items-center justify-center">
              <Package size={16} />
            </div>
          </div>
          <div className="text-2xl font-bold text-slate-900 dark:text-white mt-2">
            {totalProducts}
          </div>
        </div>

        <div className="card p-4 border border-slate-200/80 dark:border-slate-800">
          <div className="flex items-center justify-between">
            <span className="text-xs font-medium text-slate-500 dark:text-slate-400">Trạng thái danh mục</span>
            <div className="w-8 h-8 rounded-lg bg-purple-100 dark:bg-purple-950/40 text-purple-600 flex items-center justify-center">
              <FolderTree size={16} />
            </div>
          </div>
          <div className="text-2xl font-bold text-emerald-600 dark:text-emerald-400 mt-2">
            100% Hoạt động
          </div>
        </div>
      </div>

      {/* Search Input */}
      <div className="card p-4">
        <div className="relative max-w-md">
          <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={16} />
          <input
            type="text"
            value={search}
            onChange={(e) => setSearch(e.target.value)}
            placeholder="Tìm kiếm danh mục theo tên, mã slug..."
            className="input pl-9 text-xs"
          />
        </div>
      </div>

      {/* Categories Grid Table */}
      <div className="card overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs">
            <thead className="bg-slate-50 dark:bg-slate-800/60 text-slate-500 uppercase tracking-wider font-semibold border-b border-slate-200 dark:border-slate-800">
              <tr>
                <th className="py-3 px-4">Tên danh mục</th>
                <th className="py-3 px-4">Đường dẫn (Slug)</th>
                <th className="py-3 px-4">Mô tả</th>
                <th className="py-3 px-4 text-center">Số sản phẩm</th>
                <th className="py-3 px-4">Ngày tạo</th>
                <th className="py-3 px-4 text-right">Hành động</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100 dark:divide-slate-800">
              {filteredCategories.length === 0 ? (
                <tr>
                  <td colSpan={6} className="py-12 text-center text-slate-400">
                    Không tìm thấy danh mục nào phù hợp
                  </td>
                </tr>
              ) : (
                filteredCategories.map((c) => (
                  <tr
                    key={c.id}
                    className="hover:bg-slate-50/70 dark:hover:bg-slate-800/30 transition-colors"
                  >
                    <td className="py-3 px-4 font-semibold text-slate-900 dark:text-white">
                      <div className="flex items-center gap-2.5">
                        <div className="w-7 h-7 rounded-lg bg-emerald-50 dark:bg-emerald-950/30 text-brand-600 flex items-center justify-center font-bold text-xs flex-shrink-0">
                          🏸
                        </div>
                        <span>{c.name}</span>
                      </div>
                    </td>
                    <td className="py-3 px-4 font-mono text-slate-500 text-[11px]">
                      /{c.slug}
                    </td>
                    <td className="py-3 px-4 text-slate-600 dark:text-slate-300 max-w-xs truncate">
                      {c.description || 'Chưa có mô tả'}
                    </td>
                    <td className="py-3 px-4 text-center">
                      <span className="inline-flex items-center px-2 py-0.5 rounded-full font-bold text-[11px] bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-300">
                        {c.productCount} sản phẩm
                      </span>
                    </td>
                    <td className="py-3 px-4 text-slate-400 text-[11px]">
                      {c.createdAt ? formatDate(c.createdAt) : 'Hệ thống'}
                    </td>
                    <td className="py-3 px-4 text-right">
                      <div className="inline-flex items-center gap-1.5">
                        <button
                          onClick={() => handleOpenEdit(c)}
                          className="btn-ghost p-1.5 text-brand-600 hover:text-brand-700 dark:text-brand-400"
                          title="Sửa danh mục"
                        >
                          <Edit2 size={15} />
                        </button>
                        <button
                          onClick={() => setDeleteTarget(c)}
                          className="btn-ghost p-1.5 text-red-500 hover:text-red-600"
                          title="Xóa danh mục"
                        >
                          <Trash2 size={15} />
                        </button>
                      </div>
                    </td>
                  </tr>
                ))
              )}
            </tbody>
          </table>
        </div>
      </div>

      {/* Add / Edit Category Modal */}
      <Modal
        open={modalOpen}
        title={editingCategory ? 'Chỉnh sửa danh mục' : 'Thêm danh mục mới'}
        onClose={() => setModalOpen(false)}
        size="md"
      >
        <form onSubmit={handleSave} className="space-y-4">
          <div>
            <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
              Tên danh mục *
            </label>
            <input
              type="text"
              required
              value={formData.name}
              onChange={(e) => handleNameChange(e.target.value)}
              placeholder="VD: Cước đan vợt cầu lông"
              className="input text-xs"
            />
          </div>

          <div>
            <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
              Đường dẫn tĩnh (Slug)
            </label>
            <input
              type="text"
              value={formData.slug}
              onChange={(e) => setFormData({ ...formData, slug: e.target.value })}
              placeholder="cuoc-dan-vot-cau-long"
              className="input font-mono text-xs"
            />
            <p className="text-[10px] text-slate-400 mt-1">Tự động tạo từ tên danh mục</p>
          </div>

          <div>
            <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
              Mô tả danh mục
            </label>
            <textarea
              rows={3}
              value={formData.description}
              onChange={(e) => setFormData({ ...formData, description: e.target.value })}
              placeholder="Mô tả thông tin dòng sản phẩm thuộc danh mục này..."
              className="input text-xs"
            />
          </div>

          <div className="flex justify-end gap-3 pt-3 border-t border-slate-200 dark:border-slate-800">
            <button
              type="button"
              onClick={() => setModalOpen(false)}
              className="btn-secondary text-xs"
            >
              Hủy
            </button>
            <button
              type="submit"
              className="btn-primary text-xs"
            >
              {editingCategory ? 'Lưu thay đổi' : 'Tạo danh mục'}
            </button>
          </div>
        </form>
      </Modal>

      {/* Delete Confirmation */}
      <ConfirmDialog
        open={deleteTarget !== null}
        title="Xác nhận xóa danh mục"
        message={
          deleteTarget && deleteTarget.productCount > 0
            ? `Cảnh báo: Danh mục "${deleteTarget.name}" hiện đang chứa ${deleteTarget.productCount} sản phẩm. Hệ thống từ chối xóa danh mục có sản phẩm để đảm bảo an toàn dữ liệu.`
            : `Bạn có chắc chắn muốn xóa danh mục "${deleteTarget?.name}"?`
        }
        confirmLabel={deleteTarget && deleteTarget.productCount > 0 ? 'Đã hiểu' : 'Xóa danh mục'}
        cancelLabel={deleteTarget && deleteTarget.productCount > 0 ? 'Đóng' : 'Hủy'}
        danger={!(deleteTarget && deleteTarget.productCount > 0)}
        onConfirm={handleConfirmDelete}
        onCancel={() => setDeleteTarget(null)}
      />
    </div>
  );
}
