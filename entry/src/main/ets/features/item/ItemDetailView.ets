import { router } from '@kit.ArkUI';
import { AppColors, AppSpace } from '../../common/theme/AppTheme';
import { Routes } from '../../common/constants/Routes';
import { Item } from '../../data/entities/Item';
import { ItemRepository } from '../../data/repositories/ItemRepository';

@Component
export struct ItemDetailView {
  private itemRepository: ItemRepository = ItemRepository.getInstance();
  @State item: Item = ItemRepository.getInstance().listItems()[0];

  aboutToAppear(): void {
    const params = router.getParams() as Record<string, string>;
    this.item = this.itemRepository.findById(params.id) ?? this.itemRepository.listItems()[0];
  }

  build() {
    Scroll() {
      Column({ space: 14 }) {
        Row() {
          Text('‹ 物品详情')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.textPrimary)
            .onClick(() => router.back())
          Blank()
          Text('编辑')
            .fontSize(14)
            .fontColor(AppColors.primaryDark)
        }
        .width('100%')

        Column() {
          Text(this.item.category)
            .fontSize(16)
            .fontColor(AppColors.primaryDark)
        }
        .justifyContent(FlexAlign.Center)
        .height(170)
        .width('100%')
        .backgroundColor(AppColors.surfaceWarm)
        .borderRadius(AppSpace.cardRadius)

        Text(this.item.name)
          .fontSize(28)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.textPrimary)

        Row({ space: 8 }) {
          ForEach(this.item.tags, (tag: string) => {
            Text(tag)
              .fontSize(13)
              .fontColor(AppColors.primaryDark)
              .padding({ left: 12, right: 12, top: 7, bottom: 7 })
              .backgroundColor(AppColors.surfaceWarm)
              .borderRadius(AppSpace.chipRadius)
          })
        }

        DetailBlock({ title: '位置', value: this.itemRepository.locationText(this.item), action: '导航到空间' })
        DetailBlock({ title: '数量', value: `${this.item.quantity}` })
        DetailBlock({ title: '提醒', value: this.item.reminderText.length > 0 ? this.item.reminderText : '未设置' })
        DetailBlock({ title: '备注', value: this.item.note })

        Row({ space: 10 }) {
          Button('移动位置')
            .type(ButtonType.Capsule)
            .layoutWeight(1)
            .backgroundColor(AppColors.surfaceWarm)
            .fontColor(AppColors.textPrimary)
            .onClick(() => router.pushUrl({ url: Routes.spaceManage }))
          Button('加入展柜')
            .type(ButtonType.Capsule)
            .layoutWeight(1)
            .backgroundColor(AppColors.primary)
            .fontColor(Color.White)
            .onClick(() => router.pushUrl({ url: Routes.showcase }))
        }
      }
      .padding(AppSpace.pagePadding)
    }
    .backgroundColor(AppColors.background)
  }
}

@Component
struct DetailBlock {
  title: string = '';
  value: string = '';
  action: string = '';

  build() {
    Column({ space: 6 }) {
      Row() {
        Text(this.title)
          .fontSize(13)
          .fontColor(AppColors.textSecondary)
        Blank()
        if (this.action.length > 0) {
          Text(this.action)
            .fontSize(13)
            .fontColor(AppColors.primaryDark)
        }
      }
      .width('100%')
      Text(this.value)
        .fontSize(15)
        .fontColor(AppColors.textPrimary)
        .width('100%')
    }
    .alignItems(HorizontalAlign.Start)
    .padding(14)
    .backgroundColor(AppColors.surface)
    .borderRadius(AppSpace.cardRadius)
  }
}
