import SwiftUI
import WidgetKit

struct WeWeatherWidget: Widget {
    let kind = "WeWeatherWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: WeatherTimelineProvider()) { entry in
            WeatherWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Current Weather")
        .description("Shows the current weather for 08005 in Fahrenheit and Celsius.")
        .supportedFamilies([.systemSmall])
    }
}
