import { ItemCreateView } from '../features/item/ItemCreateView';

@Entry
@Component
struct ItemCreatePage {
  build() {
    Column() {
      ItemCreateView()
    }
    .height('100%')
  }
}
