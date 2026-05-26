import { Context } from '@kit.AbilityKit';
import { relationalStore } from '@kit.ArkData';
import { Category } from '../entities/Category';
import { Item } from '../entities/Item';
import { LocationNode } from '../entities/Location';
import { Tag } from '../entities/Tag';
import { INITIAL_CATEGORIES, INITIAL_ITEMS, INITIAL_LOCATIONS, INITIAL_TAGS } from '../seed/InitialData';

const DB_NAME = 'organizing_app.db';
const DB_VERSION = 1;

const STORE_CONFIG: relationalStore.StoreConfig = {
  name: DB_NAME,
  securityLevel: relationalStore.SecurityLevel.S1
};

const CREATE_LOCATION_TABLE = `
CREATE TABLE IF NOT EXISTS locations (
  id TEXT PRIMARY KEY,
  parent_id TEXT NOT NULL,
  name TEXT NOT NULL,
  type TEXT NOT NULL,
  sort_index INTEGER NOT NULL,
  created_at INTEGER NOT NULL DEFAULT 0,
  updated_at INTEGER NOT NULL DEFAULT 0
)`;

const CREATE_CATEGORY_TABLE = `
CREATE TABLE IF NOT EXISTS categories (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  sort_index INTEGER NOT NULL,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)`;

const CREATE_TAG_TABLE = `
CREATE TABLE IF NOT EXISTS tags (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  color TEXT NOT NULL,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)`;

const CREATE_ITEM_TABLE = `
CREATE TABLE IF NOT EXISTS items (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  category_id TEXT NOT NULL,
  category_name TEXT NOT NULL,
  location_id TEXT NOT NULL,
  quantity INTEGER NOT NULL,
  tags_json TEXT NOT NULL,
  note TEXT NOT NULL,
  status TEXT NOT NULL,
  reminder_text TEXT NOT NULL,
  photo_uris_json TEXT NOT NULL,
  cover_photo_uri TEXT NOT NULL,
  reminder_at INTEGER NOT NULL,
  expires_at INTEGER NOT NULL,
  minimum_stock INTEGER NOT NULL,
  importance TEXT NOT NULL,
  extra_json TEXT NOT NULL,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)`;

const CREATE_PHOTO_TABLE = `
CREATE TABLE IF NOT EXISTS photos (
  id TEXT PRIMARY KEY,
  item_id TEXT NOT NULL,
  uri TEXT NOT NULL,
  thumbnail_uri TEXT NOT NULL,
  source TEXT NOT NULL,
  sort_index INTEGER NOT NULL,
  created_at INTEGER NOT NULL
)`;

const CREATE_REMINDER_TABLE = `
CREATE TABLE IF NOT EXISTS reminders (
  id TEXT PRIMARY KEY,
  item_id TEXT NOT NULL,
  type TEXT NOT NULL,
  title TEXT NOT NULL,
  remind_at INTEGER NOT NULL,
  status TEXT NOT NULL,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
)`;

export class AppDatabase {
  private static instance: AppDatabase | undefined = undefined;
  private rdbStore: relationalStore.RdbStore | undefined = undefined;
  private ready: boolean = false;

  static getInstance(): AppDatabase {
    if (!AppDatabase.instance) {
      AppDatabase.instance = new AppDatabase();
    }
    return AppDatabase.instance;
  }

  async initialize(context: Context): Promise<void> {
    if (this.ready && this.rdbStore) {
      return;
    }

    const store = await relationalStore.getRdbStore(context, STORE_CONFIG);
    this.rdbStore = store;
    await this.createTables(store);
    await this.seedInitialData(store);
    store.version = DB_VERSION;
    this.ready = true;
  }

  getStore(): relationalStore.RdbStore | undefined {
    return this.rdbStore;
  }

  isReady(): boolean {
    return this.ready && this.rdbStore !== undefined;
  }

  private async createTables(store: relationalStore.RdbStore): Promise<void> {
    await store.executeSql(CREATE_LOCATION_TABLE);
    await store.executeSql(CREATE_CATEGORY_TABLE);
    await store.executeSql(CREATE_TAG_TABLE);
    await store.executeSql(CREATE_ITEM_TABLE);
    await store.executeSql(CREATE_PHOTO_TABLE);
    await store.executeSql(CREATE_REMINDER_TABLE);
  }

  private async seedInitialData(store: relationalStore.RdbStore): Promise<void> {
    if (await this.countRows(store, 'locations') === 0) {
      await store.batchInsert('locations', INITIAL_LOCATIONS.map((location: LocationNode) => this.locationToBucket(location)));
    }
    if (await this.countRows(store, 'categories') === 0) {
      await store.batchInsert('categories', INITIAL_CATEGORIES.map((category: Category) => this.categoryToBucket(category)));
    }
    if (await this.countRows(store, 'tags') === 0) {
      await store.batchInsert('tags', INITIAL_TAGS.map((tag: Tag) => this.tagToBucket(tag)));
    }
    if (await this.countRows(store, 'items') === 0) {
      await store.batchInsert('items', INITIAL_ITEMS.map((item: Item) => this.itemToBucket(item)));
    }
  }

  private async countRows(store: relationalStore.RdbStore, tableName: string): Promise<number> {
    const resultSet = await store.querySql(`SELECT COUNT(1) AS row_count FROM ${tableName}`);
    let count = 0;
    if (resultSet.goToNextRow()) {
      count = resultSet.getLong(resultSet.getColumnIndex('row_count'));
    }
    resultSet.close();
    return count;
  }

  private locationToBucket(location: LocationNode): relationalStore.ValuesBucket {
    return {
      id: location.id,
      parent_id: location.parentId,
      name: location.name,
      type: location.type,
      sort_index: location.sortIndex,
      created_at: 0,
      updated_at: 0
    };
  }

  private categoryToBucket(category: Category): relationalStore.ValuesBucket {
    return {
      id: category.id,
      name: category.name,
      sort_index: category.sortIndex,
      created_at: category.createdAt,
      updated_at: category.updatedAt
    };
  }

  private tagToBucket(tag: Tag): relationalStore.ValuesBucket {
    return {
      id: tag.id,
      name: tag.name,
      color: tag.color,
      created_at: tag.createdAt,
      updated_at: tag.updatedAt
    };
  }

  private itemToBucket(item: Item): relationalStore.ValuesBucket {
    return {
      id: item.id,
      name: item.name,
      category_id: item.categoryId,
      category_name: item.category,
      location_id: item.locationId,
      quantity: item.quantity,
      tags_json: JSON.stringify(item.tags),
      note: item.note,
      status: item.status,
      reminder_text: item.reminderText,
      photo_uris_json: JSON.stringify(item.photoUris),
      cover_photo_uri: item.coverPhotoUri,
      reminder_at: item.reminderAt,
      expires_at: item.expiresAt,
      minimum_stock: item.minimumStock,
      importance: item.importance,
      extra_json: item.extraJson,
      created_at: item.createdAt,
      updated_at: item.updatedAt
    };
  }
}
