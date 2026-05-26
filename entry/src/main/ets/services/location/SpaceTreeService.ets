import { LocationNode } from '../../data/entities/Location';
import { LocationRepository } from '../../data/repositories/LocationRepository';

export class SpaceTreeService {
  private static instance: SpaceTreeService | undefined = undefined;
  private repository: LocationRepository = LocationRepository.getInstance();

  static getInstance(): SpaceTreeService {
    if (!SpaceTreeService.instance) {
      SpaceTreeService.instance = new SpaceTreeService();
    }
    return SpaceTreeService.instance;
  }

  roots(): LocationNode[] {
    return this.repository.childrenOf('home');
  }

  childrenOf(parentId: string): LocationNode[] {
    return this.repository.childrenOf(parentId);
  }

  breadcrumb(locationId: string): string[] {
    const names: string[] = [];
    let cursor: LocationNode | undefined = this.repository.findById(locationId);

    while (cursor) {
      names.unshift(cursor.name);
      if (!cursor.parentId) {
        break;
      }
      cursor = this.repository.findById(cursor.parentId);
    }

    return names;
  }

  depthOf(locationId: string): number {
    return this.breadcrumb(locationId).length;
  }

  canCreateChild(parentId: string): boolean {
    return this.depthOf(parentId) < 4;
  }

  hasDuplicateName(parentId: string, name: string): boolean {
    return this.childrenOf(parentId).some((node: LocationNode) => node.name === name);
  }
}
