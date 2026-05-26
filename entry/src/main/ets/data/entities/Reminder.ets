export enum ReminderType {
  Expiration = 'expiration',
  LowStock = 'lowStock',
  Maintenance = 'maintenance',
  Custom = 'custom'
}

export enum ReminderStatus {
  Pending = 'pending',
  Done = 'done',
  Snoozed = 'snoozed',
  Deleted = 'deleted'
}

export interface Reminder {
  id: string;
  itemId: string;
  type: ReminderType;
  title: string;
  remindAt: number;
  status: ReminderStatus;
  createdAt: number;
  updatedAt: number;
}
