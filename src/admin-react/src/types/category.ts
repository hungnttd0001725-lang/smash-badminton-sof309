// ─── Category Types ───────────────────────────────────────────────────────────
export interface Category {
  id: number;
  name: string;
  slug: string;
  description: string;
  productCount: number;
  status?: 'Active' | 'Inactive';
  imageUrl?: string;
  createdAt?: string;
}

export type CategoryFormData = Omit<Category, 'id' | 'productCount' | 'createdAt'>;
