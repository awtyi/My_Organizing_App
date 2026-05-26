import { AppColors, AppSpace } from '../../common/theme/AppTheme';
import { Routes } from '../../common/constants/Routes';
import { Item, ItemImportance, ItemStatus } from '../../data/entities/Item';
import { ItemRepository } from '../../data/repositories/ItemRepository';

@Component
export struct ItemCreateView {
  private itemRepository: ItemRepository = ItemRepository.getInstance();
  @State name: string = '';
  @State note: string = '';
  @State category: string = '药品';
  @State location: string = '客厅 / 电视柜 / 第 2 层';
  @State errorText: string = '';
  @State isSaving: boolean = false;

  build() {
    Scroll() {
      Column({ space: 14 }) {
        Row() {
          Text('‹ 入库')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor(AppColors.textPrimary)
            .onClick(() => this.getUIContext().getRouter().back())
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
          .border({
            width: this.errorText.length > 0 ? 1 : 0,
            color: this.errorText.length > 0 ? AppColors.danger : AppColors.surface
          })
          .borderRadius(AppSpace.cardRadius)
          .onChange((value: string) => {
            this.name = value;
            if (this.errorText.length > 0 && value.trim().length > 0) {
              this.errorText = '';
            }
          })

        if (this.errorText.length > 0) {
          Text(this.errorText)
            .fontSize(13)
            .fontColor(AppColors.danger)
            .width('100%')
        }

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

        Button(this.isSaving ? '保存中...' : '保存入库')
          .type(ButtonType.Capsule)
          .height(48)
          .width('100%')
          .backgroundColor(this.isSaving ? AppColors.textSecondary : AppColors.primary)
          .fontColor(Color.White)
          .enabled(!this.isSaving)
          .onClick(() => {
            this.saveItem();
          })
      }
      .padding(AppSpace.pagePadding)
    }
    .backgroundColor(AppColors.background)
  }

  private saveItem(): void {
    const itemName = this.name.trim();
    if (itemName.length === 0) {
      this.errorText = '请先填写物品名称';
      this.showToast('名称不能为空');
      return;
    }

    this.isSaving = true;
    const now = Date.now();
    const item: Item = {
      id: `item-${now}`,
      name: itemName,
      categoryId: 'cat-medicine',
      category: this.category,
      locationId: 'tv-layer-2',
      quantity: 1,
      tags: ['常用', '家庭'],
      note: this.note.trim(),
      status: ItemStatus.Normal,
      reminderText: '2026-08-01 提醒',
      photoUris: [],
      coverPhotoUri: '',
      reminderAt: new Date('2026-08-01').getTime(),
      expiresAt: 0,
      minimumStock: 1,
      importance: ItemImportance.Normal,
      extraJson: '{}',
      createdAt: now,
      updatedAt: now
    };

    this.itemRepository.createItem(item)
      .then(() => {
        this.showToast('已保存入库');
        this.getUIContext().getRouter().replaceUrl({ url: Routes.itemDetail, params: { id: item.id } });
      })
      .catch((error: Error) => {
        this.errorText = '保存失败，请稍后重试';
        this.isSaving = false;
        this.showToast('保存失败');
        console.error(`Create item failed: ${JSON.stringify(error)}`);
      });
  }

  private showToast(message: string): void {
    try {
      this.getUIContext().getPromptAction().showToast({ message: message });
    } catch (error) {
      console.error(`Show toast failed: ${JSON.stringify(error)}`);
    }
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
