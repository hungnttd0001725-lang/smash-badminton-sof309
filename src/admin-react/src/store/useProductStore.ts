import { create } from 'zustand';
import type { Product } from '../types/product';
import { mockProducts } from '../data/mock/products';
import { generateId } from '../lib/utils';

interface ProductState {
  products: Product[];
  loading: boolean;
  error: string | null;
  fetchProducts: () => Promise<void>;
  addProduct: (data: Omit<Product, 'id' | 'createdAt' | 'updatedAt'>) => Promise<void>;
  updateProduct: (id: number, data: Partial<Product>) => Promise<void>;
  deleteProduct: (id: number) => Promise<void>;
}

export const useProductStore = create<ProductState>((set) => ({
  products: [],
  loading: false,
  error: null,

  fetchProducts: async () => {
    set({ loading: true, error: null });
    // [MOCK] Replace with: await ProductService.getAll()
    await new Promise((r) => setTimeout(r, 300));
    set({ products: [...mockProducts], loading: false });
  },

  addProduct: async (data) => {
    set({ loading: true });
    await new Promise((r) => setTimeout(r, 400));
    const product: Product = {
      ...data, id: generateId(),
      createdAt: new Date().toISOString(), updatedAt: new Date().toISOString(),
    };
    set((s) => ({ products: [product, ...s.products], loading: false }));
  },

  updateProduct: async (id, data) => {
    set({ loading: true });
    await new Promise((r) => setTimeout(r, 400));
    set((s) => ({
      products: s.products.map((p) =>
        p.id === id ? { ...p, ...data, updatedAt: new Date().toISOString() } : p
      ),
      loading: false,
    }));
  },

  deleteProduct: async (id) => {
    set({ loading: true });
    await new Promise((r) => setTimeout(r, 300));
    set((s) => ({ products: s.products.filter((p) => p.id !== id), loading: false }));
  },
}));
