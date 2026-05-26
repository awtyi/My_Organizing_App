import { router } from '@kit.ArkUI';
import { AppColors, AppSpace } from '../../common/theme/AppTheme';
import { Routes } from '../../common/constants/Routes';
import { SectionHeader } from '../../common/components/SectionHeader';
import { Item, ItemImportance, ItemStatus } from '../../data/entities/Item';
import { ItemRepository } from '../../data/repositories/ItemRepository';
import { ItemListView } from '../item/ItemListView';
import { SpaceView } from '../location/SpaceView';
import { SettingsView } from '../settings/SettingsView';

@Component
export struct HomeView {
  build() {
    Tabs({ barPosition: BarPosition.End }) {
      TabContent() {
        HomeDashboard()
      }
      .tabBar('首页')

      TabContent() {
        ItemListView()
      }
      .tabBar('物品')

      TabContent() {
        SpaceView()
      }
      .tabBar('空间')

      TabContent() {
        SettingsView()
      }
      .tabBar('我的')
    }
    .height('100%')
    .backgroundColor(AppColors.background)
  }
}

@Component
struct HomeDashboard {
  private itemRepository: ItemRepository = ItemRepository.getInstance();
  @State recentItems: Item[] = [];

  aboutToAppear(): void {
    this.recentItems = this.itemRepository.listItems();
  }

  @Builder
  private QuickAction(text: string, route: string) {
    Button(text)
      .type(ButtonType.Capsule)
      .backgroundColor(AppColors.primary)
      .fontColor(Color.White)
      .height(44)
      .layoutWeight(1)
      .onClick(() => {
        router.pushUrl({ url: route });
      })
  }

  build() {
    Scroll() {
      Column({ space: 14 }) {
        Row() {
          Column({ space: 4 }) {
            Text('物归家')
              .fontSize(28)
              .fontWeight(FontWeight.Bold)
              .fontColor(AppColors.textPrimary)
            Text('今天有 3 件事待处理')
              .fontSize(14)
              .fontColor(AppColors.textSecondary)
          }
          .alignItems(HorizontalAlign.Start)

          Blank()

          Button('设置')
            .type(ButtonType.Capsule)
            .backgroundColor(AppColors.surfaceWarm)
            .fontColor(AppColors.textPrimary)
        }
        .width('100%')

        Row({ space: 12 }) {
          this.QuickAction('拍照入库', Routes.itemCreate)
          this.QuickAction('文字入库', Routes.itemCreate)
        }

        TextInput({ placeholder: '搜索物品、位置、标签' })
          .height(44)
          .backgroundColor(AppColors.surface)
          .borderRadius(22)
          .padding({ left: 16, right: 16 })

        SectionHeader({ title: '待处理', actionText: '查看全部', onAction: () => router.pushUrl({ url: Routes.reminder }) })

        Row({ space: 12 }) {
          SummaryCard({ title: '快过期', value: '2', tone: AppColors.accent })
          SummaryCard({ title: '待补货', value: '1', tone: AppColors.primary })
        }

        SectionHeader({ title: '最近物品', actionText: '全部' })

        Grid() {
          ForEach(this.recentItems, (item: Item) => {
            GridItem() {
              ItemMiniCard({ item: item, locationText: this.itemRepository.locationText(item) })
            }
          }, (item: Item) => item.id)
        }
        .columnsTemplate('1fr 1fr')
        .columnsGap(12)
        .rowsGap(12)
        .height(236)

        SectionHeader({ title: '常用空间' })

        Row({ space: 8 }) {
          ForEach(['客厅电视柜', '书房抽屉', '床下收纳箱'], (spaceName: string) => {
            Text(spaceName)
              .fontSize(13)
              .fontColor(AppColors.primaryDark)
              .padding({ left: 12, right: 12, top: 8, bottom: 8 })
              .backgroundColor(AppColors.surfaceWarm)
              .borderRadius(AppSpace.chipRadius)
          })
        }
        .width('100%')
      }
      .padding(AppSpace.pagePadding)
    }
  }
}

@Component
struct SummaryCard {
  title: string = '';
  value: string = '';
  tone: string = AppColors.accent;

  build() {
    Column({ space: 8 }) {
      Text(this.title)
        .fontSize(14)
        .fontColor(AppColors.textSecondary)
      Text(this.value)
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .fontColor(AppColors.textPrimary)
    }
    .alignItems(HorizontalAlign.Start)
    .padding(16)
    .layoutWeight(1)
    .height(100)
    .backgroundColor(AppColors.surface)
    .border({ width: 1, color: this.tone })
    .borderRadius(AppSpace.cardRadius)
  }
}

@Component
struct ItemMiniCard {
  item: Item = {
    id: '',
    name: '',
    categoryId: '',
    category: '',
    locationId: '',
    quantity: 0,
    tags: [],
    note: '',
    status: ItemStatus.Normal,
    reminderText: '',
    photoUris: [],
    coverPhotoUri: '',
    reminderAt: 0,
    expiresAt: 0,
    minimumStock: 1,
    importance: ItemImportance.Normal,
    extraJson: '{}',
    createdAt: 0,
    updatedAt: 0
  };
  locationText: string = '';

  build() {
    Column({ space: 8 }) {
      Text(this.item.category)
        .fontSize(12)
        .fontColor(AppColors.primaryDark)
      Text(this.item.name)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor(AppColors.textPrimary)
      Text(this.locationText)
        .fontSize(12)
        .fontColor(AppColors.textSecondary)
        .maxLines(1)
      if (this.item.reminderText.length > 0) {
        Text(this.item.reminderText)
          .fontSize(12)
          .fontColor(AppColors.danger)
      }
    }
    .alignItems(HorizontalAlign.Start)
    .padding(14)
    .height(108)
    .backgroundColor(AppColors.surface)
    .borderRadius(AppSpace.cardRadius)
    .onClick(() => {
      router.pushUrl({ url: Routes.itemDetail, params: { id: this.item.id } });
    })
  }
}
