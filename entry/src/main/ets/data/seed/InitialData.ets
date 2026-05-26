import { Category } from '../entities/Category';
import { Item, ItemImportance, ItemStatus } from '../entities/Item';
import { LocationNode, LocationType } from '../entities/Location';
import { Tag } from '../entities/Tag';

const SEED_TIME = 1716600000000;

export const INITIAL_CATEGORIES: Category[] = [
  { id: 'cat-medicine', name: '药品', sortIndex: 1, createdAt: SEED_TIME, updatedAt: SEED_TIME },
  { id: 'cat-tool', name: '工具', sortIndex: 2, createdAt: SEED_TIME, updatedAt: SEED_TIME },
  { id: 'cat-document', name: '证件', sortIndex: 3, createdAt: SEED_TIME, updatedAt: SEED_TIME },
  { id: 'cat-collection', name: '收藏', sortIndex: 4, createdAt: SEED_TIME, updatedAt: SEED_TIME },
  { id: 'cat-consumable', name: '耗材', sortIndex: 5, createdAt: SEED_TIME, updatedAt: SEED_TIME }
];

export const INITIAL_TAGS: Tag[] = [
  { id: 'tag-family', name: '家庭', color: '#4F7D5A', createdAt: SEED_TIME, updatedAt: SEED_TIME },
  { id: 'tag-common', name: '常用', color: '#4F7D5A', createdAt: SEED_TIME, updatedAt: SEED_TIME },
  { id: 'tag-important', name: '重要', color: '#B24C35', createdAt: SEED_TIME, updatedAt: SEED_TIME },
  { id: 'tag-restock', name: '待补货', color: '#B24C35', createdAt: SEED_TIME, updatedAt: SEED_TIME },
  { id: 'tag-showcase', name: '展柜', color: '#6D5A3A', createdAt: SEED_TIME, updatedAt: SEED_TIME }
];

export const INITIAL_LOCATIONS: LocationNode[] = [
  { id: 'home', parentId: '', name: '家', type: LocationType.Home, sortIndex: 0 },
  { id: 'living', parentId: 'home', name: '客厅', type: LocationType.Room, sortIndex: 1 },
  { id: 'study', parentId: 'home', name: '书房', type: LocationType.Room, sortIndex: 2 },
  { id: 'bedroom', parentId: 'home', name: '卧室', type: LocationType.Room, sortIndex: 3 },
  { id: 'tv-cabinet', parentId: 'living', name: '电视柜', type: LocationType.Storage, sortIndex: 1 },
  { id: 'tea-drawer', parentId: 'living', name: '茶几抽屉', type: LocationType.Storage, sortIndex: 2 },
  { id: 'tv-layer-2', parentId: 'tv-cabinet', name: '第 2 层', type: LocationType.Layer, sortIndex: 2 },
  { id: 'desk-drawer', parentId: 'study', name: '书桌抽屉', type: LocationType.Storage, sortIndex: 1 },
  { id: 'bookcase-left', parentId: 'study', name: '左侧书柜', type: LocationType.Storage, sortIndex: 2 },
  { id: 'under-bed-box', parentId: 'bedroom', name: '床下收纳箱', type: LocationType.Storage, sortIndex: 1 }
];

export const INITIAL_ITEMS: Item[] = [
  {
    id: 'item-cold-medicine',
    name: '感冒药',
    categoryId: 'cat-medicine',
    category: '药品',
    locationId: 'tv-layer-2',
    quantity: 1,
    tags: ['家庭', '常用'],
    note: '饭后服用，剩半盒。',
    status: ItemStatus.Expiring,
    reminderText: '7 天后过期',
    photoUris: [],
    coverPhotoUri: '',
    reminderAt: 0,
    expiresAt: 1722470400000,
    minimumStock: 1,
    importance: ItemImportance.Normal,
    extraJson: '{}',
    createdAt: SEED_TIME,
    updatedAt: SEED_TIME
  },
  {
    id: 'item-passport',
    name: '护照',
    categoryId: 'cat-document',
    category: '证件',
    locationId: 'desk-drawer',
    quantity: 1,
    tags: ['重要'],
    note: '与签证材料放在一起。',
    status: ItemStatus.Important,
    reminderText: '到期前提醒',
    photoUris: [],
    coverPhotoUri: '',
    reminderAt: 0,
    expiresAt: 0,
    minimumStock: 1,
    importance: ItemImportance.Critical,
    extraJson: '{}',
    createdAt: SEED_TIME,
    updatedAt: SEED_TIME
  },
  {
    id: 'item-battery',
    name: '电池',
    categoryId: 'cat-consumable',
    category: '耗材',
    locationId: 'tv-cabinet',
    quantity: 2,
    tags: ['待补货'],
    note: '遥控器备用电池。',
    status: ItemStatus.LowStock,
    reminderText: '库存不足',
    photoUris: [],
    coverPhotoUri: '',
    reminderAt: 0,
    expiresAt: 0,
    minimumStock: 4,
    importance: ItemImportance.Normal,
    extraJson: '{}',
    createdAt: SEED_TIME,
    updatedAt: SEED_TIME
  },
  {
    id: 'item-figure',
    name: '手办 A',
    categoryId: 'cat-collection',
    category: '收藏',
    locationId: 'bookcase-left',
    quantity: 1,
    tags: ['展柜'],
    note: '放入奶油小展柜。',
    status: ItemStatus.Normal,
    reminderText: '',
    photoUris: [],
    coverPhotoUri: '',
    reminderAt: 0,
    expiresAt: 0,
    minimumStock: 1,
    importance: ItemImportance.Normal,
    extraJson: '{}',
    createdAt: SEED_TIME,
    updatedAt: SEED_TIME
  }
];
