import { ReminderView } from '../features/reminder/ReminderView';

@Entry
@Component
struct ReminderPage {
  build() {
    Column() {
      ReminderView()
    }
    .height('100%')
  }
}
