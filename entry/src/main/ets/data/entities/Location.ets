export enum LocationType {
  Home = 'home',
  Room = 'room',
  Storage = 'storage',
  Layer = 'layer'
}

export interface LocationNode {
  id: string;
  parentId: string;
  name: string;
  type: LocationType;
  sortIndex: number;
}
