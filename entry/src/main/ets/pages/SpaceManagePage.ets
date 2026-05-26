import { SpaceManageView } from '../features/location/SpaceManageView';

@Entry
@Component
struct SpaceManagePage {
  build() {
    Column() {
      SpaceManageView()
    }
    .height('100%')
  }
}
