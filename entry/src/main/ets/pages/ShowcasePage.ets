import { ShowcaseView } from '../features/showcase/ShowcaseView';

@Entry
@Component
struct ShowcasePage {
  build() {
    Column() {
      ShowcaseView()
    }
    .height('100%')
  }
}
