export enum ItemStatus {
  Normal = 'normal',
  Expiring = 'expiring',
  LowStock = 'lowStock',
  Important = 'important'
}

export enum ItemImportance {
  Normal = 'normal',
  Important = 'important',
  Critical = 'critical'
}

export interface Item {
  id: string;
  name: string;
  categoryId: string;
  category: string;
  locationId: string;
  quantity: number;
  tags: string[];
  note: string;
  status: ItemStatus;
  reminderText: string;
  photoUris: string[];
  coverPhotoUri: string;
  reminderAt: number;
  expiresAt: number;
  minimumStock: number;
  importance: ItemImportance;
  extraJson: string;
  createdAt: number;
  updatedAt: number;
}
