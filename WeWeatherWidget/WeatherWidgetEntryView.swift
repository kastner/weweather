import SwiftUI
import WidgetKit
import WeatherCore

struct WeatherWidgetEntryView: View {
    let entry: WidgetWeatherEntry

    var body: some View {
        TemperatureOnlyWidgetCardContentView(model: entry.model)
            .containerBackground(for: .widget) {
                TemperatureOnlyWidgetBackgroundView()
            }
    }
}
