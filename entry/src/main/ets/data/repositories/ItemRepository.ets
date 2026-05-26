import { Item, ItemStatus } from '../entities/Item';
import { SpaceTreeService } from '../../services/location/SpaceTreeService';

export class ItemRepository {
  private static instance: ItemRepository | undefined = undefined;

  private items: Item[] = [
    {
      id: 'item-cold-medicine',
      name: '感冒药',
      category: '药品',
      locationId: 'tv-layer-2',
      quantity: 1,
      tags: ['家庭', '常用'],
      note: '饭后服用，剩半盒。',
      status: ItemStatus.Expiring,
      reminderText: '7 天后过期',
      createdAt: 1716600000000,
      updatedAt: 1716600000000
    },
    {
      id: 'item-passport',
      name: '护照',
      category: '证件',
      locationId: 'desk-drawer',
      quantity: 1,
      tags: ['重要'],
      note: '与签证材料放在一起。',
      status: ItemStatus.Important,
      reminderText: '到期前提醒',
      createdAt: 1716600000000,
      updatedAt: 1716600000000
    },
    {
      id: 'item-battery',
      name: '电池',
      category: '耗材',
      locationId: 'tv-cabinet',
      quantity: 2,
      tags: ['待补货'],
      note: '遥控器备用电池。',
      status: ItemStatus.LowStock,
      reminderText: '库存不足',
      createdAt: 1716600000000,
      updatedAt: 1716600000000
    },
    {
      id: 'item-figure',
      name: '手办 A',
      category: '收藏',
      locationId: 'bookcase-left',
      quantity: 1,
      tags: ['展柜'],
      note: '放入奶油小展柜。',
      status: ItemStatus.Normal,
      reminderText: '',
      createdAt: 1716600000000,
      updatedAt: 1716600000000
    }
  ];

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
}
