import { Item, ItemImportance, ItemStatus } from '../entities/Item';
import { AppDatabase } from '../local/AppDatabase';
import { INITIAL_ITEMS } from '../seed/InitialData';
import { relationalStore } from '@kit.ArkData';
import { SpaceTreeService } from '../../services/location/SpaceTreeService';

export class ItemRepository {
  private static instance: ItemRepository | undefined = undefined;

  private items: Item[] = INITIAL_ITEMS.slice();

  static getInstance(): ItemRepository {
    if (!ItemRepository.instance) {
      ItemRepository.instance = new ItemRepository();
    }
    return ItemRepository.instance;
  }

  listItems(): Item[] {
    return this.items.slice();
  }

  findById(id: string): Item | undefined {
    return this.items.find((item: Item) => item.id === id);
  }

  listByLocation(locationId: string): Item[] {
    return this.items.filter((item: Item) => item.locationId === locationId);
  }

  listReminders(): Item[] {
    return this.items.filter((item: Item) => item.status === ItemStatus.Expiring || item.status === ItemStatus.LowStock);
  }

  locationText(item: Item): string {
    return SpaceTreeService.getInstance().breadcrumb(item.locationId).join(' / ');
  }

  async createItem(item: Item): Promise<void> {
    await this.saveItem(item);
  }

  async updateItem(item: Item): Promise<void> {
    await this.saveItem(item);
  }

  async deleteItem(id: string): Promise<void> {
    const store = AppDatabase.getInstance().getStore();
    if (store) {
      const predicates = new relationalStore.RdbPredicates('items');
      predicates.equalTo('id', id);
      await store.delete(predicates);
    }
    this.items = this.items.filter((item: Item) => item.id !== id);
  }

  async reloadFromStore(): Promise<void> {
    const store = AppDatabase.getInstance().getStore();
    if (!store) {
      return;
    }

    const resultSet = await store.querySql(
      'SELECT id, name, category_id, category_name, location_id, quantity, tags_json, note, status, reminder_text, ' +
        'photo_uris_json, cover_photo_uri, reminder_at, expires_at, minimum_stock, importance, extra_json, created_at, updated_at ' +
        'FROM items ORDER BY updated_at DESC'
    );
    const loaded: Item[] = [];
    while (resultSet.goToNextRow()) {
      loaded.push({
        id: resultSet.getString(resultSet.getColumnIndex('id')),
        name: resultSet.getString(resultSet.getColumnIndex('name')),
        categoryId: resultSet.getString(resultSet.getColumnIndex('category_id')),
        category: resultSet.getString(resultSet.getColumnIndex('category_name')),
        locationId: resultSet.getString(resultSet.getColumnIndex('location_id')),
        quantity: resultSet.getLong(resultSet.getColumnIndex('quantity')),
        tags: this.parseStringArray(resultSet.getString(resultSet.getColumnIndex('tags_json'))),
        note: resultSet.getString(resultSet.getColumnIndex('note')),
        status: resultSet.getString(resultSet.getColumnIndex('status')) as ItemStatus,
        reminderText: resultSet.getString(resultSet.getColumnIndex('reminder_text')),
        photoUris: this.parseStringArray(resultSet.getString(resultSet.getColumnIndex('photo_uris_json'))),
        coverPhotoUri: resultSet.getString(resultSet.getColumnIndex('cover_photo_uri')),
        reminderAt: resultSet.getLong(resultSet.getColumnIndex('reminder_at')),
        expiresAt: resultSet.getLong(resultSet.getColumnIndex('expires_at')),
        minimumStock: resultSet.getLong(resultSet.getColumnIndex('minimum_stock')),
        importance: resultSet.getString(resultSet.getColumnIndex('importance')) as ItemImportance,
        extraJson: resultSet.getString(resultSet.getColumnIndex('extra_json')),
        createdAt: resultSet.getLong(resultSet.getColumnIndex('created_at')),
        updatedAt: resultSet.getLong(resultSet.getColumnIndex('updated_at'))
      });
    }
    resultSet.close();

    if (loaded.length > 0) {
      this.items = loaded;
    }
  }

  private parseStringArray(value: string): string[] {
    try {
      const parsed = JSON.parse(value) as string[];
      return parsed;
    } catch (error) {
      return [];
    }
  }

  private async saveItem(item: Item): Promise<void> {
    const store = AppDatabase.getInstance().getStore();
    if (store) {
      await store.insert('items', this.itemToBucket(item), relationalStore.ConflictResolution.ON_CONFLICT_REPLACE);
    }

    const index = this.items.findIndex((candidate: Item) => candidate.id === item.id);
    if (index >= 0) {
      this.items[index] = item;
    } else {
      this.items.unshift(item);
    }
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
