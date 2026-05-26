import { Context } from '@kit.AbilityKit';
import { preferences } from '@kit.ArkData';

const SETTINGS_FILE = 'organizing_settings';
const KEY_FIRST_LAUNCH_DONE = 'firstLaunchDone';
const KEY_DEFAULT_LOCATION_ID = 'defaultLocationId';
const KEY_SYNC_ENABLED = 'syncEnabled';

export interface AppSettings {
  firstLaunchDone: boolean;
  defaultLocationId: string;
  syncEnabled: boolean;
}

const DEFAULT_SETTINGS: AppSettings = {
  firstLaunchDone: false,
  defaultLocationId: 'tv-layer-2',
  syncEnabled: false
};

export class SettingsRepository {
  private static instance: SettingsRepository | undefined = undefined;
  private preferencesStore: preferences.Preferences | undefined = undefined;
  private settings: AppSettings = DEFAULT_SETTINGS;

  static getInstance(): SettingsRepository {
    if (!SettingsRepository.instance) {
      SettingsRepository.instance = new SettingsRepository();
    }
    return SettingsRepository.instance;
  }

  async initialize(context: Context): Promise<void> {
    this.preferencesStore = await preferences.getPreferences(context, SETTINGS_FILE);
    await this.reload();
  }

  getSettings(): AppSettings {
    return {
      firstLaunchDone: this.settings.firstLaunchDone,
      defaultLocationId: this.settings.defaultLocationId,
      syncEnabled: this.settings.syncEnabled
    };
  }

  async setFirstLaunchDone(value: boolean): Promise<void> {
    this.settings.firstLaunchDone = value;
    await this.persist(KEY_FIRST_LAUNCH_DONE, value);
  }

  async setDefaultLocationId(locationId: string): Promise<void> {
    this.settings.defaultLocationId = locationId;
    await this.persist(KEY_DEFAULT_LOCATION_ID, locationId);
  }

  async setSyncEnabled(value: boolean): Promise<void> {
    this.settings.syncEnabled = value;
    await this.persist(KEY_SYNC_ENABLED, value);
  }

  private async reload(): Promise<void> {
    if (!this.preferencesStore) {
      return;
    }

    this.settings = {
      firstLaunchDone: await this.preferencesStore.get(KEY_FIRST_LAUNCH_DONE, DEFAULT_SETTINGS.firstLaunchDone) as boolean,
      defaultLocationId: await this.preferencesStore.get(KEY_DEFAULT_LOCATION_ID, DEFAULT_SETTINGS.defaultLocationId) as string,
      syncEnabled: await this.preferencesStore.get(KEY_SYNC_ENABLED, DEFAULT_SETTINGS.syncEnabled) as boolean
    };
  }

  private async persist(key: string, value: preferences.ValueType): Promise<void> {
    if (!this.preferencesStore) {
      return;
    }

    await this.preferencesStore.put(key, value);
    await this.preferencesStore.flush();
  }
}
