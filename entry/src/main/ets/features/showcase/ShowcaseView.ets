import { router } from '@kit.ArkUI';
import { AppColors, AppSpace } from '../../common/theme/AppTheme';

@Component
export struct ShowcaseView {
  @State slots: string[] = ['手办 A', '模型 B', '+', '相机', '徽章', '空位', '空位', '空位', '空位'];

  build() {
    Scroll() {
      Column({ space: 14 }) {
        Row() {
          Text('‹ 我的展柜')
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

        Column({ space: 4 }) {
          Text('奶油小展柜')
            .fontSize(22)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.textPrimary)
          Text('12 件收藏品 · 最近更新 2 天前')
            .fontSize(13)
            .fontColor(AppColors.textSecondary)
        }
        .alignItems(HorizontalAlign.Start)
        .width('100%')

        Grid() {
          ForEach(this.slots, (slot: string) => {
            GridItem() {
              Column() {
                Text(slot)
                  .fontSize(15)
                  .fontColor(slot === '空位' ? AppColors.textSecondary : AppColors.textPrimary)
              }
              .justifyContent(FlexAlign.Center)
              .height(92)
              .backgroundColor(slot === '空位' ? '#FFF7EA' : AppColors.surface)
              .borderRadius(AppSpace.cardRadius)
              .border({ width: 1, color: AppColors.border })
            }
          }, (slot: string, index: number) => `${slot}-${index}`)
        }
        .columnsTemplate('1fr 1fr 1fr')
        .columnsGap(10)
        .rowsGap(10)
        .height(300)

        Row({ space: 10 }) {
          Button('更换主题')
            .type(ButtonType.Capsule)
            .layoutWeight(1)
            .backgroundColor(AppColors.surfaceWarm)
            .fontColor(AppColors.textPrimary)
          Button('添加收藏品')
            .type(ButtonType.Capsule)
            .layoutWeight(1)
            .backgroundColor(AppColors.primary)
            .fontColor(Color.White)
        }
      }
      .padding(AppSpace.pagePadding)
    }
    .backgroundColor(AppColors.background)
  }
}
