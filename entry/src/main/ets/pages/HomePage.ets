import { HomeView } from '../features/home/HomeView';

@Entry
@Component
struct HomePage {
  build() {
    Column() {
      HomeView()
    }
    .height('100%')
  }
}
