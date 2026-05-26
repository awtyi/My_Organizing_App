export enum PhotoSource {
  Camera = 'camera',
  Gallery = 'gallery',
  Imported = 'imported'
}

export interface Photo {
  id: string;
  itemId: string;
  uri: string;
  thumbnailUri: string;
  source: PhotoSource;
  sortIndex: number;
  createdAt: number;
}
