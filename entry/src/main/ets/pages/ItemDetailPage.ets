import { ItemDetailView } from '../features/item/ItemDetailView';

@Entry
@Component
struct ItemDetailPage {
  build() {
    Column() {
      ItemDetailView()
    }
    .height('100%')
  }
}
