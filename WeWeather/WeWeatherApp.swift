import SwiftUI
import WidgetKit

@main
struct WeWeatherApp: App {
    init() {
        WidgetCenter.shared.reloadAllTimelines()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
