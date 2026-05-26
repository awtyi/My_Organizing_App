import { router } from '@kit.ArkUI';
import { AppColors, AppSpace } from '../../common/theme/AppTheme';
import { Routes } from '../../common/constants/Routes';
import { Item } from '../../data/entities/Item';
import { LocationNode } from '../../data/entities/Location';
import { ItemRepository } from '../../data/repositories/ItemRepository';
import { SpaceTreeService } from '../../services/location/SpaceTreeService';

@Component
export struct SpaceView {
  private spaceTree: SpaceTreeService = SpaceTreeService.getInstance();
  private itemRepository: ItemRepository = ItemRepository.getInstance();
  @State rooms: LocationNode[] = [];
  @State selectedRoomId: string = 'living';
  @State selectedStorageId: string = 'tv-cabinet';

  aboutToAppear(): void {
    this.rooms = this.spaceTree.roots();
  }

  build() {
    Scroll() {
      Column({ space: 12 }) {
        Row() {
          Text('空间')
            .fontSize(26)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.textPrimary)
          Blank()
          Button('管理')
            .type(ButtonType.Capsule)
            .backgroundColor(AppColors.surfaceWarm)
            .fontColor(AppColors.textPrimary)
            .onClick(() => router.pushUrl({ url: Routes.spaceManage }))
          Button('+ 新建')
            .type(ButtonType.Capsule)
            .backgroundColor(AppColors.primary)
            .fontColor(Color.White)
            .margin({ left: 8 })
        }
        .width('100%')

        Text('家 > 客厅 > 电视柜')
          .fontSize(13)
          .fontColor(AppColors.textSecondary)
          .width('100%')

        Text('房间')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.textPrimary)
          .width('100%')

        Row({ space: 8 }) {
          ForEach(this.rooms, (room: LocationNode) => {
            Text(room.name)
              .fontSize(13)
              .fontColor(room.id === this.selectedRoomId ? Color.White : AppColors.textSecondary)
              .padding({ left: 12, right: 12, top: 7, bottom: 7 })
              .backgroundColor(room.id === this.selectedRoomId ? AppColors.primary : AppColors.surfaceWarm)
              .borderRadius(AppSpace.chipRadius)
              .onClick(() => {
                this.selectedRoomId = room.id;
                const firstChild = this.spaceTree.childrenOf(room.id)[0];
                if (firstChild) {
                  this.selectedStorageId = firstChild.id;
                }
              })
          }, (room: LocationNode) => room.id)
        }

        Text('收纳点')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.textPrimary)
          .width('100%')

        Column({ space: 8 }) {
          ForEach(this.spaceTree.childrenOf(this.selectedRoomId), (node: LocationNode) => {
            Row() {
              Column({ space: 4 }) {
                Text(node.name)
                  .fontSize(16)
                  .fontWeight(FontWeight.Medium)
                  .fontColor(AppColors.textPrimary)
                Text(`${this.itemRepository.listByLocation(node.id).length} 件物品`)
                  .fontSize(12)
                  .fontColor(AppColors.textSecondary)
              }
              .alignItems(HorizontalAlign.Start)
              Blank()
              Text('>')
                .fontColor(AppColors.textSecondary)
            }
            .padding(14)
            .width('100%')
            .backgroundColor(node.id === this.selectedStorageId ? AppColors.surfaceWarm : AppColors.surface)
            .borderRadius(AppSpace.cardRadius)
            .onClick(() => {
              this.selectedStorageId = node.id;
            })
          }, (node: LocationNode) => node.id)
        }

        Text('当前位置物品')
          .fontSize(18)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.textPrimary)
          .width('100%')

        Row({ space: 8 }) {
          ForEach(this.itemRepository.listByLocation(this.selectedStorageId), (item: Item) => {
            Text(item.name)
              .fontSize(13)
              .fontColor(AppColors.primaryDark)
              .padding({ left: 12, right: 12, top: 7, bottom: 7 })
              .backgroundColor(AppColors.surface)
              .borderRadius(AppSpace.chipRadius)
              .onClick(() => router.pushUrl({ url: Routes.itemDetail, params: { id: item.id } }))
          }, (item: Item) => item.id)
        }
        .width('100%')
      }
      .padding(AppSpace.pagePadding)
    }
    .backgroundColor(AppColors.background)
  }
}
