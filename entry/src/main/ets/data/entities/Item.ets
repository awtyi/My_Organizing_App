export enum ItemStatus {
  Normal = 'normal',
  Expiring = 'expiring',
  LowStock = 'lowStock',
  Important = 'important'
}

export interface Item {
  id: string;
  name: string;
  category: string;
  locationId: string;
  quantity: number;
  tags: string[];
  note: string;
  status: ItemStatus;
  reminderText: string;
  createdAt: number;
  updatedAt: number;
}
