// ─── Product Types ───────────────────────────────────────────────────────────
export interface Product {
  id: number;
  name: string;
  category: string;
  categoryId: number;
  price: number;
  stock: number;
  status: 'Active' | 'Inactive';
  description: string;
  imageUrl: string;
  createdAt: string;
  updatedAt: string;
}

export type ProductFormData = Omit<Product, 'id' | 'createdAt' | 'updatedAt'>;
