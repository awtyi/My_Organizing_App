import { AbilityConstant, UIAbility, Want } from '@kit.AbilityKit';
import { hilog } from '@kit.PerformanceAnalysisKit';
import { window } from '@kit.ArkUI';
import { AppDatabase } from '../data/local/AppDatabase';
import { ItemRepository } from '../data/repositories/ItemRepository';
import { LocationRepository } from '../data/repositories/LocationRepository';
import { SettingsRepository } from '../data/repositories/SettingsRepository';

const DOMAIN = 0x0001;

export default class EntryAbility extends UIAbility {
  onCreate(want: Want, launchParam: AbilityConstant.LaunchParam): void {
    hilog.info(DOMAIN, 'EntryAbility', 'onCreate');
    this.initializeDataLayer();
  }

  onDestroy(): void {
    hilog.info(DOMAIN, 'EntryAbility', 'onDestroy');
  }

  onWindowStageCreate(windowStage: window.WindowStage): void {
    windowStage.loadContent('pages/HomePage', (err) => {
      if (err.code) {
        hilog.error(DOMAIN, 'EntryAbility', 'Failed to load HomePage: %{public}s', JSON.stringify(err));
      }
    });
  }

  onWindowStageDestroy(): void {
    hilog.info(DOMAIN, 'EntryAbility', 'onWindowStageDestroy');
  }

  onForeground(): void {
    hilog.info(DOMAIN, 'EntryAbility', 'onForeground');
  }

  onBackground(): void {
    hilog.info(DOMAIN, 'EntryAbility', 'onBackground');
  }

  private initializeDataLayer(): void {
    AppDatabase.getInstance()
      .initialize(this.context)
      .then(async () => {
        await LocationRepository.getInstance().reloadFromStore();
        await ItemRepository.getInstance().reloadFromStore();
        await SettingsRepository.getInstance().initialize(this.context);
        hilog.info(DOMAIN, 'EntryAbility', 'Data layer initialized');
      })
      .catch((error: Error) => {
        hilog.error(DOMAIN, 'EntryAbility', 'Data layer initialization failed: %{public}s', JSON.stringify(error));
      });
  }
}
