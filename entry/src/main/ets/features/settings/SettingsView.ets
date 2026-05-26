import { AppColors, AppSpace } from '../../common/theme/AppTheme';

@Component
export struct SettingsView {
  build() {
    Scroll() {
      Column({ space: 12 }) {
        Text('我的')
          .fontSize(26)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.textPrimary)
          .width('100%')

        SettingCard({ title: '华为账号登录', subtitle: '开启后可多设备同步', trailing: '未登录' })

        SettingGroup({ title: '数据与同步', rows: ['云同步', '导入/导出', '存储空间'] })
        SettingGroup({ title: '鸿蒙特色', rows: ['桌面卡片管理', '元服务入口设置'] })
        SettingGroup({ title: '安全与隐私', rows: ['隐私政策', '用户协议', '权限管理'] })
        SettingGroup({ title: '帮助与反馈', rows: ['使用帮助', '问题反馈', '关于物归家'] })
      }
      .padding(AppSpace.pagePadding)
    }
    .backgroundColor(AppColors.background)
  }
}

@Component
struct SettingCard {
  title: string = '';
  subtitle: string = '';
  trailing: string = '';

  build() {
    Row() {
      Column({ space: 4 }) {
        Text(this.title)
          .fontSize(16)
          .fontWeight(FontWeight.Bold)
          .fontColor(AppColors.textPrimary)
        Text(this.subtitle)
          .fontSize(12)
          .fontColor(AppColors.textSecondary)
      }
      .alignItems(HorizontalAlign.Start)
      Blank()
      Text(this.trailing)
        .fontSize(13)
        .fontColor(AppColors.primaryDark)
    }
    .padding(14)
    .width('100%')
    .backgroundColor(AppColors.surface)
    .borderRadius(AppSpace.cardRadius)
  }
}

@Component
struct SettingGroup {
  title: string = '';
  rows: string[] = [];

  build() {
    Column({ space: 8 }) {
      Text(this.title)
        .fontSize(16)
        .fontWeight(FontWeight.Bold)
        .fontColor(AppColors.textPrimary)
        .width('100%')
      Column() {
        ForEach(this.rows, (row: string) => {
          Row() {
            Text(row)
              .fontSize(15)
              .fontColor(AppColors.textPrimary)
            Blank()
            Text('>')
              .fontColor(AppColors.textSecondary)
          }
          .height(42)
          .width('100%')
        })
      }
      .padding({ left: 14, right: 14, top: 6, bottom: 6 })
      .backgroundColor(AppColors.surface)
      .borderRadius(AppSpace.cardRadius)
    }
    .width('100%')
  }
}
