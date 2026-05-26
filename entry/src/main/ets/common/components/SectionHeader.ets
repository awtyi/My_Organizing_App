import { AppColors } from '../theme/AppTheme';

@Component
export struct SectionHeader {
  title: string = '';
  actionText: string = '';
  onAction: () => void = () => {};

  build() {
    Row() {
      Text(this.title)
        .fontSize(18)
        .fontWeight(FontWeight.Bold)
        .fontColor(AppColors.textPrimary)

      Blank()

      if (this.actionText.length > 0) {
        Text(this.actionText)
          .fontSize(13)
          .fontColor(AppColors.primaryDark)
          .onClick(() => {
            this.onAction();
          })
      }
    }
    .width('100%')
    .padding({ top: 8, bottom: 8 })
  }
}
