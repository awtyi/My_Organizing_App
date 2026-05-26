import { router } from '@kit.ArkUI';
import { AppColors, AppSpace } from '../../common/theme/AppTheme';

@Component
export struct ItemCreateView {
  @State name: string = '';
  @State note: string = '';
  @State category: string = '药品';
  @State location: string = '客厅 / 电视柜 / 第 2 层';

  build() {
    Scroll() {
      Column({ space: 14 }) {
        Row() {
          Text('‹ 入库')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.textPrimary)
            .onClick(() => router.back())
          Blank()
        }
        .width('100%')

        Column({ space: 8 }) {
          Text('+ 添加照片/拍照')
            .fontSize(16)
            .fontColor(AppColors.primaryDark)
        }
        .justifyContent(FlexAlign.Center)
        .height(150)
        .width('100%')
        .backgroundColor(AppColors.surfaceWarm)
        .borderRadius(AppSpace.cardRadius)

        Text('名称')
          .fontSize(14)
          .fontColor(AppColors.textSecondary)
        TextInput({ placeholder: '例如：感冒药 / 螺丝刀 / 护照', text: this.name })
          .height(46)
          .backgroundColor(AppColors.surface)
          .borderRadius(AppSpace.cardRadius)
          .onChange((value: string) => {
            this.name = value;
          })

        Text('AI 建议：感冒药、药品、保质期提醒')
          .fontSize(13)
          .fontColor(AppColors.primaryDark)

        InfoRow({ label: '类别', value: this.category })
        InfoRow({ label: '位置', value: this.location })
        InfoRow({ label: '数量', value: '-   1   +' })
        InfoRow({ label: '提醒', value: '开启  2026-08-01' })

        Text('标签')
          .fontSize(14)
          .fontColor(AppColors.textSecondary)
        Row({ space: 8 }) {
          ForEach(['常用', '家庭', '+'], (tag: string) => {
            Text(tag)
              .fontSize(13)
              .fontColor(AppColors.primaryDark)
              .padding({ left: 12, right: 12, top: 7, bottom: 7 })
              .backgroundColor(AppColors.surfaceWarm)
              .borderRadius(AppSpace.chipRadius)
          })
        }

        Text('备注')
          .fontSize(14)
          .fontColor(AppColors.textSecondary)
        TextArea({ placeholder: '例如：放在第二层，饭后服用', text: this.note })
          .height(88)
          .backgroundColor(AppColors.surface)
          .borderRadius(AppSpace.cardRadius)
          .onChange((value: string) => {
            this.note = value;
          })

        Button('保存入库')
          .type(ButtonType.Capsule)
          .height(48)
          .width('100%')
          .backgroundColor(AppColors.primary)
          .fontColor(Color.White)
          .onClick(() => router.back())
      }
      .padding(AppSpace.pagePadding)
    }
    .backgroundColor(AppColors.background)
  }
}

@Component
struct InfoRow {
  label: string = '';
  value: string = '';

  build() {
    Row() {
      Text(this.label)
        .fontSize(14)
        .fontColor(AppColors.textSecondary)
      Blank()
      Text(this.value)
        .fontSize(15)
        .fontColor(AppColors.textPrimary)
    }
    .width('100%')
    .height(46)
    .padding({ left: 14, right: 14 })
    .backgroundColor(AppColors.surface)
    .borderRadius(AppSpace.cardRadius)
  }
}
