import { router } from '@kit.ArkUI';
import { AppColors, AppSpace } from '../../common/theme/AppTheme';

@Component
export struct SpaceManageView {
  build() {
    Scroll() {
      Column({ space: 14 }) {
        Row() {
          Text('‹ 空间维护')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.textPrimary)
            .onClick(() => router.back())
          Blank()
          Text('保存')
            .fontSize(14)
            .fontColor(AppColors.primaryDark)
        }
        .width('100%')

        Column({ space: 8 }) {
          TreeLine({ level: 0, text: '家' })
          TreeLine({ level: 1, text: '客厅' })
          TreeLine({ level: 2, text: '电视柜' })
          TreeLine({ level: 3, text: '第 1 层' })
          TreeLine({ level: 3, text: '第 2 层' })
          TreeLine({ level: 2, text: '茶几抽屉' })
          TreeLine({ level: 1, text: '书房' })
          TreeLine({ level: 2, text: '书桌抽屉' })
          TreeLine({ level: 2, text: '左侧书柜' })
          TreeLine({ level: 1, text: '卧室' })
          TreeLine({ level: 2, text: '床下收纳箱' })
        }
        .padding(14)
        .width('100%')
        .backgroundColor(AppColors.surface)
        .borderRadius(AppSpace.cardRadius)

        Grid() {
          ForEach(['+ 房间', '+ 柜子/收纳点', '+ 层级', '重命名', '移动', '排序', '合并'], (action: string) => {
            GridItem() {
              Button(action)
                .type(ButtonType.Capsule)
                .fontColor(AppColors.textPrimary)
                .backgroundColor(AppColors.surfaceWarm)
            }
          })
        }
        .columnsTemplate('1fr 1fr')
        .columnsGap(10)
        .rowsGap(10)
        .height(180)

        Text('规则：根节点固定为“家”；第一级是房间，第二级是柜子/收纳点，第三级是层或抽屉。首版最多 4 层，删除空间前必须先处理其中物品。')
          .fontSize(13)
          .fontColor(AppColors.textSecondary)
          .lineHeight(20)
      }
      .padding(AppSpace.pagePadding)
    }
    .backgroundColor(AppColors.background)
  }
}

@Component
struct TreeLine {
  level: number = 0;
  text: string = '';

  build() {
    Row() {
      Text(`${'  '.repeat(this.level)}${this.level === 0 ? '' : '└ '} ${this.text}`)
        .fontSize(15)
        .fontColor(AppColors.textPrimary)
      Blank()
      if (this.level > 0) {
        Text('更多')
          .fontSize(12)
          .fontColor(AppColors.primaryDark)
      }
    }
    .height(30)
    .width('100%')
  }
}
