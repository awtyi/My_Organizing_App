import { router } from '@kit.ArkUI';
import { AppColors, AppSpace } from '../../common/theme/AppTheme';
import { Routes } from '../../common/constants/Routes';
import { Item } from '../../data/entities/Item';
import { ItemRepository } from '../../data/repositories/ItemRepository';

@Component
export struct ReminderView {
  private itemRepository: ItemRepository = ItemRepository.getInstance();
  @State items: Item[] = [];

  aboutToAppear(): void {
    this.items = this.itemRepository.listReminders();
  }

  build() {
    Scroll() {
      Column({ space: 12 }) {
        Row() {
          Text('‹ 提醒')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.textPrimary)
            .onClick(() => router.back())
          Blank()
        }
        .width('100%')

        Row({ space: 10 }) {
          ReminderSummary({ title: '今天', value: '1' })
          ReminderSummary({ title: '7 天内', value: '2' })
          ReminderSummary({ title: '待补', value: '1' })
        }

        Row({ space: 8 }) {
          ForEach(['全部', '过期', '补货', '维护', '重要'], (filter: string) => {
            Text(filter)
              .fontSize(13)
              .fontColor(filter === '全部' ? Color.White : AppColors.textSecondary)
              .padding({ left: 12, right: 12, top: 7, bottom: 7 })
              .backgroundColor(filter === '全部' ? AppColors.primary : AppColors.surfaceWarm)
              .borderRadius(AppSpace.chipRadius)
          })
        }

        ForEach(this.items, (item: Item) => {
          Row() {
            Column({ space: 5 }) {
              Text(item.name)
                .fontSize(16)
                .fontWeight(FontWeight.Bold)
                .fontColor(AppColors.textPrimary)
              Text(item.reminderText)
                .fontSize(13)
                .fontColor(AppColors.danger)
              Text(this.itemRepository.locationText(item))
                .fontSize(12)
                .fontColor(AppColors.textSecondary)
            }
            .alignItems(HorizontalAlign.Start)
            Blank()
            Text('完成')
              .fontSize(13)
              .fontColor(AppColors.primaryDark)
          }
          .padding(14)
          .width('100%')
          .backgroundColor(AppColors.surface)
          .borderRadius(AppSpace.cardRadius)
          .onClick(() => router.pushUrl({ url: Routes.itemDetail, params: { id: item.id } }))
        }, (item: Item) => item.id)
      }
      .padding(AppSpace.pagePadding)
    }
    .backgroundColor(AppColors.background)
  }
}

@Component
struct ReminderSummary {
  title: string = '';
  value: string = '';

  build() {
    Column({ space: 6 }) {
      Text(this.title)
        .fontSize(13)
        .fontColor(AppColors.textSecondary)
      Text(this.value)
        .fontSize(24)
        .fontWeight(FontWeight.Bold)
        .fontColor(AppColors.textPrimary)
    }
    .alignItems(HorizontalAlign.Start)
    .layoutWeight(1)
    .padding(14)
    .backgroundColor(AppColors.surface)
    .borderRadius(AppSpace.cardRadius)
  }
}
