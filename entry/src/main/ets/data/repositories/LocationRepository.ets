import { LocationNode, LocationType } from '../entities/Location';
import { AppDatabase } from '../local/AppDatabase';
import { INITIAL_LOCATIONS } from '../seed/InitialData';

export class LocationRepository {
  private static instance: LocationRepository | undefined = undefined;

  private locations: LocationNode[] = INITIAL_LOCATIONS.slice();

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
      .sort((left: LocationNode, right: LocationNode) => this.compareLocation(left, right));
  }

  async reloadFromStore(): Promise<void> {
    const store = AppDatabase.getInstance().getStore();
    if (!store) {
      return;
    }

    const resultSet = await store.querySql(
      'SELECT id, parent_id, name, type, sort_index FROM locations ORDER BY parent_id ASC, sort_index ASC'
    );
    const loaded: LocationNode[] = [];
    while (resultSet.goToNextRow()) {
      loaded.push({
        id: resultSet.getString(resultSet.getColumnIndex('id')),
        parentId: resultSet.getString(resultSet.getColumnIndex('parent_id')),
        name: resultSet.getString(resultSet.getColumnIndex('name')),
        type: resultSet.getString(resultSet.getColumnIndex('type')) as LocationType,
        sortIndex: resultSet.getLong(resultSet.getColumnIndex('sort_index'))
      });
    }
    resultSet.close();

    if (loaded.length > 0) {
      this.locations = loaded;
    }
  }

  private compareLocation(left: LocationNode, right: LocationNode): number {
    if (left.sortIndex !== right.sortIndex) {
      return left.sortIndex - right.sortIndex;
    }
    return left.name.localeCompare(right.name);
  }
}
