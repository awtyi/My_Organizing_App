import { router } from '@kit.ArkUI';
import { AppColors, AppSpace } from '../../common/theme/AppTheme';
import { Routes } from '../../common/constants/Routes';
import { Item } from '../../data/entities/Item';
import { ItemRepository } from '../../data/repositories/ItemRepository';

@Component
export struct ItemListView {
  private itemRepository: ItemRepository = ItemRepository.getInstance();
  @State items: Item[] = [];
  @State categories: string[] = ['全部', '药品', '工具', '证件', '收藏'];

  aboutToAppear(): void {
    this.items = this.itemRepository.listItems();
  }

  build() {
    Scroll() {
      Column({ space: 12 }) {
        Row() {
          Text('物品')
            .fontSize(26)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.textPrimary)
          Blank()
          Button('+ 入库')
            .type(ButtonType.Capsule)
            .backgroundColor(AppColors.primary)
            .fontColor(Color.White)
            .onClick(() => router.pushUrl({ url: Routes.itemCreate }))
        }
        .width('100%')

        TextInput({ placeholder: '搜索物品、位置、标签' })
          .height(42)
          .backgroundColor(AppColors.surface)
          .borderRadius(21)
          .padding({ left: 14, right: 14 })

        Row({ space: 8 }) {
          ForEach(this.categories, (category: string) => {
            Text(category)
              .fontSize(13)
              .fontColor(category === '全部' ? Color.White : AppColors.textSecondary)
              .padding({ left: 12, right: 12, top: 7, bottom: 7 })
              .backgroundColor(category === '全部' ? AppColors.primary : AppColors.surfaceWarm)
              .borderRadius(AppSpace.chipRadius)
          })
        }
        .width('100%')

        Row({ space: 8 }) {
          ForEach(['位置', '提醒', '重要', '排序'], (filter: string) => {
            Text(filter)
              .fontSize(13)
              .fontColor(AppColors.primaryDark)
              .padding({ left: 12, right: 12, top: 7, bottom: 7 })
              .backgroundColor(AppColors.surface)
              .borderRadius(AppSpace.chipRadius)
          })
        }
        .width('100%')

        Grid() {
          ForEach(this.items, (item: Item) => {
            GridItem() {
              Column({ space: 8 }) {
                Text(item.category)
                  .fontSize(12)
                  .fontColor(AppColors.primaryDark)
                Text(item.name)
                  .fontSize(17)
                  .fontWeight(FontWeight.Bold)
                  .fontColor(AppColors.textPrimary)
                Text(this.itemRepository.locationText(item))
                  .fontSize(12)
                  .fontColor(AppColors.textSecondary)
                  .maxLines(1)
                if (item.reminderText.length > 0) {
                  Text(item.reminderText)
                    .fontSize(12)
                    .fontColor(AppColors.danger)
                }
              }
              .alignItems(HorizontalAlign.Start)
              .padding(14)
              .height(132)
              .backgroundColor(AppColors.surface)
              .borderRadius(AppSpace.cardRadius)
              .onClick(() => router.pushUrl({ url: Routes.itemDetail, params: { id: item.id } }))
            }
          }, (item: Item) => item.id)
        }
        .columnsTemplate('1fr 1fr')
        .columnsGap(12)
        .rowsGap(12)
        .height(560)
      }
      .padding(AppSpace.pagePadding)
    }
    .backgroundColor(AppColors.background)
  }
}
