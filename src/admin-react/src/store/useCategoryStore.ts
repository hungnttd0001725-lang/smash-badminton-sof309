import { create } from 'zustand';
import type { Category } from '../types/category';
import { mockCategories } from '../data/mock/categories';
import { generateId, slugify } from '../lib/utils';

interface CategoryState {
  categories: Category[];
  loading: boolean;
  error: string | null;
  fetchCategories: () => Promise<void>;
  addCategory: (data: Omit<Category, 'id' | 'productCount' | 'createdAt'>) => Promise<void>;
  updateCategory: (id: number, data: Partial<Category>) => Promise<void>;
  deleteCategory: (id: number) => Promise<{ success: boolean; message: string }>;
}

export const useCategoryStore = create<CategoryState>((set, get) => ({
  categories: [],
  loading: false,
  error: null,

  fetchCategories: async () => {
    set({ loading: true, error: null });
    await new Promise((r) => setTimeout(r, 250));
    set({ categories: [...mockCategories], loading: false });
  },

  addCategory: async (data) => {
    set({ loading: true });
    await new Promise((r) => setTimeout(r, 300));
    const existing = get().categories.find(
      (c) => c.name.toLowerCase() === data.name.toLowerCase()
    );
    if (existing) {
      set({ loading: false });
      throw new Error('Tên danh mục đã tồn tại');
    }
    const cat: Category = {
      ...data, id: generateId(), productCount: 0,
      slug: slugify(data.name), createdAt: new Date().toISOString(),
    };
    set((s) => ({ categories: [...s.categories, cat], loading: false }));
  },

  updateCategory: async (id, data) => {
    set({ loading: true });
    await new Promise((r) => setTimeout(r, 300));
    set((s) => ({
      categories: s.categories.map((c) => (c.id === id ? { ...c, ...data } : c)),
      loading: false,
    }));
  },

  deleteCategory: async (id) => {
    const cat = get().categories.find((c) => c.id === id);
    if (cat && cat.productCount > 0) {
      return { success: false, message: `Không thể xóa: danh mục "${cat.name}" còn ${cat.productCount} sản phẩm.` };
    }
    set({ loading: true });
    await new Promise((r) => setTimeout(r, 300));
    set((s) => ({ categories: s.categories.filter((c) => c.id !== id), loading: false }));
    return { success: true, message: 'Xóa danh mục thành công' };
  },
}));
