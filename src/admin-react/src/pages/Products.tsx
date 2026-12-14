import React, { useState, useEffect, useMemo } from 'react';
import {
  Plus, Search, Edit2, Trash2, Package, AlertCircle, CheckCircle,
  Eye, Filter, ArrowUpDown, RefreshCw, X
} from 'lucide-react';
import { useProductStore } from '../store/useProductStore';
import { useCategoryStore } from '../store/useCategoryStore';
import { useUIStore } from '../store/useUIStore';
import type { Product } from '../types/product';
import { formatCurrency, formatDateTime } from '../lib/utils';
import { Modal, ConfirmDialog, Badge, Pagination } from '../components/common';

const ITEMS_PER_PAGE = 8;

export default function Products() {
  const { products, loading, fetchProducts, addProduct, updateProduct, deleteProduct } = useProductStore();
  const { categories, fetchCategories } = useCategoryStore();
  const { addToast } = useUIStore();

  const [search, setSearch] = useState('');
  const [selectedCategory, setSelectedCategory] = useState<string>('all');
  const [selectedStatus, setSelectedStatus] = useState<string>('all');
  const [selectedStock, setSelectedStock] = useState<string>('all');
  const [currentPage, setCurrentPage] = useState(1);

  // Modals state
  const [modalOpen, setModalOpen] = useState(false);
  const [editingProduct, setEditingProduct] = useState<Product | null>(null);
  const [deleteId, setDeleteId] = useState<number | null>(null);
  const [viewProduct, setViewProduct] = useState<Product | null>(null);

  // Form State
  const [formData, setFormData] = useState({
    name: '',
    category: 'Vợt cầu lông',
    categoryId: 1,
    price: 0,
    stock: 0,
    status: 'Active' as 'Active' | 'Inactive',
    description: '',
    imageUrl: 'https://placehold.co/100x100/059669/white?text=SP',
  });

  useEffect(() => {
    fetchProducts();
    fetchCategories();
  }, [fetchProducts, fetchCategories]);

  // Reset or initialize form
  const handleOpenAdd = () => {
    setEditingProduct(null);
    setFormData({
      name: '',
      category: categories[0]?.name || 'Vợt cầu lông',
      categoryId: categories[0]?.id || 1,
      price: 1000000,
      stock: 10,
      status: 'Active',
      description: '',
      imageUrl: 'https://placehold.co/100x100/059669/white?text=SP',
    });
    setModalOpen(true);
  };

  const handleOpenEdit = (p: Product) => {
    setEditingProduct(p);
    setFormData({
      name: p.name,
      category: p.category,
      categoryId: p.categoryId,
      price: p.price,
      stock: p.stock,
      status: p.status,
      description: p.description,
      imageUrl: p.imageUrl,
    });
    setModalOpen(true);
  };

  const handleSave = async (e: React.FormEvent) => {
    e.preventDefault();
    if (!formData.name.trim()) {
      addToast({ type: 'warning', title: 'Thiếu thông tin', message: 'Vui lòng nhập tên sản phẩm' });
      return;
    }

    try {
      if (editingProduct) {
        await updateProduct(editingProduct.id, formData);
        addToast({ type: 'success', title: 'Thành công', message: `Đã cập nhật sản phẩm "${formData.name}"` });
      } else {
        await addProduct(formData);
        addToast({ type: 'success', title: 'Thành công', message: `Đã thêm sản phẩm "${formData.name}"` });
      }
      setModalOpen(false);
    } catch (err: any) {
      addToast({ type: 'error', title: 'Lỗi', message: err.message || 'Không thể lưu sản phẩm' });
    }
  };

  const handleConfirmDelete = async () => {
    if (!deleteId) return;
    try {
      await deleteProduct(deleteId);
      addToast({ type: 'success', title: 'Thành công', message: 'Đã xóa sản phẩm thành công' });
    } catch (err: any) {
      addToast({ type: 'error', title: 'Lỗi', message: 'Không thể xóa sản phẩm' });
    } finally {
      setDeleteId(null);
    }
  };

  // Filtered & Paginated list
  const filteredProducts = useMemo(() => {
    return products.filter((p) => {
      const matchSearch =
        p.name.toLowerCase().includes(search.toLowerCase()) ||
        p.description.toLowerCase().includes(search.toLowerCase());
      const matchCat = selectedCategory === 'all' || p.category === selectedCategory;
      const matchStat = selectedStatus === 'all' || p.status === selectedStatus;
      const matchStock =
        selectedStock === 'all'
          ? true
          : selectedStock === 'out'
          ? p.stock === 0
          : selectedStock === 'low'
          ? p.stock > 0 && p.stock <= 5
          : p.stock > 5;
      return matchSearch && matchCat && matchStat && matchStock;
    });
  }, [products, search, selectedCategory, selectedStatus, selectedStock]);

  const totalPages = Math.ceil(filteredProducts.length / ITEMS_PER_PAGE);
  const paginatedProducts = useMemo(() => {
    const start = (currentPage - 1) * ITEMS_PER_PAGE;
    return filteredProducts.slice(start, start + ITEMS_PER_PAGE);
  }, [filteredProducts, currentPage]);

  const totalCount = products.length;
  const activeCount = products.filter(p => p.status === 'Active').length;
  const lowStockCount = products.filter(p => p.stock > 0 && p.stock <= 5).length;
  const outOfStockCount = products.filter(p => p.stock === 0).length;

  return (
    <div className="space-y-6">
      {/* Top Header & Stats */}
      <div className="flex flex-col sm:flex-row sm:items-center justify-between gap-4">
        <div>
          <h2 className="text-xl font-bold text-slate-900 dark:text-white">
            Danh sách Sản phẩm
          </h2>
          <p className="text-xs text-slate-500 dark:text-slate-400">
            Quản lý kho hàng, giá bán, tồn kho và danh mục thiết bị cầu lông
          </p>
        </div>
        <div className="flex items-center gap-2">
          <button
            onClick={() => fetchProducts()}
            className="btn-secondary py-2 px-3 text-xs"
            title="Tải lại dữ liệu"
          >
            <RefreshCw size={14} className={loading ? 'animate-spin' : ''} /> Làm mới
          </button>
          <button
            onClick={handleOpenAdd}
            className="btn-primary py-2 px-4 text-xs font-semibold flex items-center gap-1.5"
          >
            <Plus size={16} /> Thêm sản phẩm mới
          </button>
        </div>
      </div>

      {/* KPI mini-cards */}
      <div className="grid grid-cols-2 md:grid-cols-4 gap-3">
        <div className="card p-4 border border-slate-200/80 dark:border-slate-800">
          <div className="text-xs text-slate-500 dark:text-slate-400 font-medium">Tổng sản phẩm</div>
          <div className="text-xl font-bold text-slate-900 dark:text-white mt-1">{totalCount}</div>
        </div>
        <div className="card p-4 border border-emerald-200 dark:border-emerald-900/40 bg-emerald-50/30 dark:bg-emerald-950/20">
          <div className="text-xs text-emerald-700 dark:text-emerald-400 font-medium">Đang kinh doanh</div>
          <div className="text-xl font-bold text-emerald-700 dark:text-emerald-300 mt-1">{activeCount}</div>
        </div>
        <div className="card p-4 border border-amber-200 dark:border-amber-900/40 bg-amber-50/30 dark:bg-amber-950/20">
          <div className="text-xs text-amber-700 dark:text-amber-400 font-medium">Sắp hết hàng (&le; 5)</div>
          <div className="text-xl font-bold text-amber-700 dark:text-amber-300 mt-1">{lowStockCount}</div>
        </div>
        <div className="card p-4 border border-red-200 dark:border-red-900/40 bg-red-50/30 dark:bg-red-950/20">
          <div className="text-xs text-red-700 dark:text-red-400 font-medium">Đã hết hàng (0)</div>
          <div className="text-xl font-bold text-red-700 dark:text-red-300 mt-1">{outOfStockCount}</div>
        </div>
      </div>

      {/* Filter and Search Bar */}
      <div className="card p-4 space-y-3">
        <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3">
          {/* Search */}
          <div className="relative">
            <Search className="absolute left-3 top-1/2 -translate-y-1/2 text-slate-400" size={16} />
            <input
              type="text"
              value={search}
              onChange={(e) => { setSearch(e.target.value); setCurrentPage(1); }}
              placeholder="Tìm theo tên sản phẩm…"
              className="input pl-9 text-xs"
            />
          </div>

          {/* Category Filter */}
          <select
            value={selectedCategory}
            onChange={(e) => { setSelectedCategory(e.target.value); setCurrentPage(1); }}
            className="input text-xs"
          >
            <option value="all">Tất cả danh mục</option>
            {categories.map((c) => (
              <option key={c.id} value={c.name}>{c.name}</option>
            ))}
          </select>

          {/* Status Filter */}
          <select
            value={selectedStatus}
            onChange={(e) => { setSelectedStatus(e.target.value); setCurrentPage(1); }}
            className="input text-xs"
          >
            <option value="all">Tất cả trạng thái</option>
            <option value="Active">Đang kinh doanh</option>
            <option value="Inactive">Ngừng kinh doanh</option>
          </select>

          {/* Stock Filter */}
          <select
            value={selectedStock}
            onChange={(e) => { setSelectedStock(e.target.value); setCurrentPage(1); }}
            className="input text-xs"
          >
            <option value="all">Tất cả tồn kho</option>
            <option value="in">Còn nhiều (&gt; 5)</option>
            <option value="low">Sắp hết (&le; 5)</option>
            <option value="out">Hết hàng (0)</option>
          </select>
        </div>
      </div>

      {/* Product Table */}
      <div className="card overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-left text-xs">
            <thead className="bg-slate-50 dark:bg-slate-800/60 text-slate-500 uppercase tracking-wider font-semibold border-b border-slate-200 dark:border-slate-800">
              <tr>
                <th className="py-3 px-4">Sản phẩm</th>
                <th className="py-3 px-4">Danh mục</th>
                <th className="py-3 px-4">Giá niêm yết</th>
                <th className="py-3 px-4 text-center">Tồn kho</th>
                <th className="py-3 px-4 text-center">Trạng thái</th>
                <th className="py-3 px-4 text-right">Thao tác</th>
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100 dark:divide-slate-800">
              {paginatedProducts.length === 0 ? (
                <tr>
                  <td colSpan={6} className="py-12 text-center text-slate-400">
                    Không tìm thấy sản phẩm nào phù hợp với bộ lọc
                  </td>
                </tr>
              ) : (
                paginatedProducts.map((p) => {
                  const isLow = p.stock > 0 && p.stock <= 5;
                  const isOut = p.stock === 0;

                  return (
                    <tr
                      key={p.id}
                      className="hover:bg-slate-50/70 dark:hover:bg-slate-800/30 transition-colors"
                    >
                      <td className="py-3 px-4">
                        <div className="flex items-center gap-3">
                          <div className="w-12 h-12 rounded-xl bg-gradient-to-br from-slate-50 to-slate-100 dark:from-slate-800 dark:to-slate-900 border border-slate-200/80 dark:border-slate-700/80 p-1 flex items-center justify-center flex-shrink-0 shadow-xs overflow-hidden group">
                            <img
                              src={p.imageUrl}
                              alt={p.name}
                              className="max-h-full max-w-full object-contain filter drop-shadow-xs group-hover:scale-110 transition-transform duration-300"
                              onError={(e: any) => {
                                e.target.src = 'https://placehold.co/48x48/059669/white?text=🏸';
                              }}
                            />
                          </div>
                          <div className="min-w-0">
                            <p className="font-semibold text-slate-900 dark:text-white truncate max-w-xs md:max-w-md">
                              {p.name}
                            </p>
                            <p className="text-[11px] text-slate-400 truncate max-w-xs">
                              {p.description}
                            </p>
                          </div>
                        </div>
                      </td>
                      <td className="py-3 px-4 text-slate-600 dark:text-slate-300 font-medium">
                        {p.category}
                      </td>
                      <td className="py-3 px-4 font-bold text-slate-900 dark:text-white">
                        {formatCurrency(p.price)}
                      </td>
                      <td className="py-3 px-4 text-center">
                        <span
                          className={`inline-flex items-center px-2 py-0.5 rounded-full font-bold text-[11px] ${
                            isOut
                              ? 'bg-red-100 text-red-700 dark:bg-red-950/40 dark:text-red-400'
                              : isLow
                              ? 'bg-amber-100 text-amber-700 dark:bg-amber-950/40 dark:text-amber-400'
                              : 'bg-slate-100 text-slate-700 dark:bg-slate-800 dark:text-slate-300'
                          }`}
                        >
                          {p.stock}
                        </span>
                      </td>
                      <td className="py-3 px-4 text-center">
                        <Badge variant={p.status === 'Active' ? 'green' : 'gray'}>
                          {p.status === 'Active' ? 'Đang bán' : 'Tạm dừng'}
                        </Badge>
                      </td>
                      <td className="py-3 px-4 text-right">
                        <div className="inline-flex items-center gap-1.5">
                          <button
                            onClick={() => setViewProduct(p)}
                            className="btn-ghost p-1.5 text-slate-500 hover:text-slate-800 dark:hover:text-white"
                            title="Xem chi tiết"
                          >
                            <Eye size={15} />
                          </button>
                          <button
                            onClick={() => handleOpenEdit(p)}
                            className="btn-ghost p-1.5 text-brand-600 hover:text-brand-700 dark:text-brand-400"
                            title="Chỉnh sửa"
                          >
                            <Edit2 size={15} />
                          </button>
                          <button
                            onClick={() => setDeleteId(p.id)}
                            className="btn-ghost p-1.5 text-red-500 hover:text-red-600"
                            title="Xóa sản phẩm"
                          >
                            <Trash2 size={15} />
                          </button>
                        </div>
                      </td>
                    </tr>
                  );
                })
              )}
            </tbody>
          </table>
        </div>

        {/* Pagination bar */}
        <div className="px-4 py-2 border-t border-slate-200 dark:border-slate-800 flex items-center justify-between">
          <span className="text-xs text-slate-500">
            Hiển thị {paginatedProducts.length} trên tổng {filteredProducts.length} sản phẩm
          </span>
          <Pagination
            page={currentPage}
            totalPages={totalPages}
            onPageChange={(p) => setCurrentPage(p)}
          />
        </div>
      </div>

      {/* Add / Edit Product Modal */}
      <Modal
        open={modalOpen}
        title={editingProduct ? 'Chỉnh sửa sản phẩm' : 'Thêm sản phẩm mới'}
        onClose={() => setModalOpen(false)}
        size="lg"
      >
        <form onSubmit={handleSave} className="space-y-4">
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
            <div className="md:col-span-2">
              <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                Tên sản phẩm *
              </label>
              <input
                type="text"
                required
                value={formData.name}
                onChange={(e) => setFormData({ ...formData, name: e.target.value })}
                placeholder="VD: Vợt Yonex Astrox 100ZZ"
                className="input text-xs"
              />
            </div>

            <div>
              <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                Danh mục sản phẩm
              </label>
              <select
                value={formData.category}
                onChange={(e) => {
                  const cat = categories.find((c) => c.name === e.target.value);
                  setFormData({
                    ...formData,
                    category: e.target.value,
                    categoryId: cat ? cat.id : 1,
                  });
                }}
                className="input text-xs"
              >
                {categories.map((c) => (
                  <option key={c.id} value={c.name}>{c.name}</option>
                ))}
              </select>
            </div>

            <div>
              <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                Trạng thái kinh doanh
              </label>
              <select
                value={formData.status}
                onChange={(e) => setFormData({ ...formData, status: e.target.value as any })}
                className="input text-xs"
              >
                <option value="Active">Đang kinh doanh (Active)</option>
                <option value="Inactive">Ngừng kinh doanh (Inactive)</option>
              </select>
            </div>

            <div>
              <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                Giá niêm yết (VND) *
              </label>
              <input
                type="number"
                min="0"
                step="10000"
                required
                value={formData.price}
                onChange={(e) => setFormData({ ...formData, price: Number(e.target.value) })}
                className="input text-xs"
              />
            </div>

            <div>
              <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                Số lượng tồn kho *
              </label>
              <input
                type="number"
                min="0"
                required
                value={formData.stock}
                onChange={(e) => setFormData({ ...formData, stock: Number(e.target.value) })}
                className="input text-xs"
              />
            </div>

            <div className="md:col-span-2">
              <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                URL Hình ảnh sản phẩm
              </label>
              <input
                type="text"
                value={formData.imageUrl}
                onChange={(e) => setFormData({ ...formData, imageUrl: e.target.value })}
                placeholder="https://..."
                className="input text-xs"
              />
            </div>

            <div className="md:col-span-2">
              <label className="block text-xs font-semibold text-slate-700 dark:text-slate-300 mb-1">
                Mô tả chi tiết sản phẩm
              </label>
              <textarea
                rows={3}
                value={formData.description}
                onChange={(e) => setFormData({ ...formData, description: e.target.value })}
                placeholder="Mô tả chất liệu, trọng lượng, điểm cân bằng, xuất xứ..."
                className="input text-xs"
              />
            </div>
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
              {editingProduct ? 'Cập nhật sản phẩm' : 'Thêm mới'}
            </button>
          </div>
        </form>
      </Modal>

      {/* View Product Details Modal */}
      <Modal
        open={!!viewProduct}
        title="Chi tiết sản phẩm"
        onClose={() => setViewProduct(null)}
        size="md"
      >
        {viewProduct && (
          <div className="space-y-4 text-xs">
            <div className="flex items-center gap-4">
              <div className="w-24 h-24 rounded-2xl bg-gradient-to-br from-slate-50 to-slate-100 dark:from-slate-800 dark:to-slate-900 border border-slate-200 dark:border-slate-700 p-2 flex items-center justify-center flex-shrink-0 shadow-sm overflow-hidden">
                <img
                  src={viewProduct.imageUrl}
                  alt={viewProduct.name}
                  className="max-h-full max-w-full object-contain filter drop-shadow-md"
                  onError={(e: any) => {
                    e.target.src = 'https://placehold.co/96x96/059669/white?text=🏸';
                  }}
                />
              </div>
              <div>
                <h4 className="text-base font-bold text-slate-900 dark:text-white">
                  {viewProduct.name}
                </h4>
                <p className="text-slate-500 mt-0.5">Danh mục: <span className="font-semibold text-slate-700 dark:text-slate-300">{viewProduct.category}</span></p>
                <div className="mt-2">
                  <Badge variant={viewProduct.status === 'Active' ? 'green' : 'gray'}>
                    {viewProduct.status === 'Active' ? 'Đang kinh doanh' : 'Ngừng kinh doanh'}
                  </Badge>
                </div>
              </div>
            </div>

            <div className="grid grid-cols-2 gap-3 py-3 border-y border-slate-100 dark:border-slate-800">
              <div>
                <span className="text-slate-400">Giá bán:</span>
                <p className="font-bold text-brand-600 text-sm">{formatCurrency(viewProduct.price)}</p>
              </div>
              <div>
                <span className="text-slate-400">Tồn kho:</span>
                <p className="font-bold text-slate-900 dark:text-white text-sm">{viewProduct.stock} sản phẩm</p>
              </div>
              <div>
                <span className="text-slate-400">Ngày tạo:</span>
                <p className="text-slate-700 dark:text-slate-300">{formatDateTime(viewProduct.createdAt)}</p>
              </div>
              <div>
                <span className="text-slate-400">Cập nhật:</span>
                <p className="text-slate-700 dark:text-slate-300">{formatDateTime(viewProduct.updatedAt)}</p>
              </div>
            </div>

            <div>
              <span className="text-slate-400 block mb-1">Mô tả:</span>
              <p className="text-slate-700 dark:text-slate-300 leading-relaxed bg-slate-50 dark:bg-slate-800/40 p-3 rounded-lg">
                {viewProduct.description || 'Chưa có mô tả chi tiết'}
              </p>
            </div>

            <div className="flex justify-end pt-2">
              <button
                onClick={() => setViewProduct(null)}
                className="btn-secondary text-xs"
              >
                Đóng
              </button>
            </div>
          </div>
        )}
      </Modal>

      {/* Delete Confirmation */}
      <ConfirmDialog
        open={deleteId !== null}
        title="Xóa sản phẩm"
        message="Bạn có chắc chắn muốn xóa sản phẩm này? Hành động này sẽ loại bỏ sản phẩm khỏi danh mục hiển thị."
        confirmLabel="Xóa sản phẩm"
        danger
        onConfirm={handleConfirmDelete}
        onCancel={() => setDeleteId(null)}
      />
    </div>
  );
}
