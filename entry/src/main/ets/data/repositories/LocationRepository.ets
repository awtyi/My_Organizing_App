import { LocationNode, LocationType } from '../entities/Location';

export class LocationRepository {
  private static instance: LocationRepository | undefined = undefined;

  private locations: LocationNode[] = [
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

  static getInstance(): LocationRepository {
    if (!LocationRepository.instance) {
      LocationRepository.instance = new LocationRepository();
    }
    return LocationRepository.instance;
  }

  list(): LocationNode[] {
    return this.locations.slice();
  }

  findById(id: string): LocationNode | undefined {
    return this.locations.find((location: LocationNode) => location.id === id);
  }

  childrenOf(parentId: string): LocationNode[] {
    return this.locations
      .filter((location: LocationNode) => location.parentId === parentId)
      .sort((left: LocationNode, right: LocationNode) => left.sortIndex - right.sortIndex);
  }
}
