import SwiftUI
import WidgetKit
import WeatherCore

struct WeWeatherWidget: Widget {
    let kind = WeWeatherWidgetIdentity.kind

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: WeatherTimelineProvider()) { entry in
            WeatherWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("WeWeather Temperatures")
        .description("Shows only the current temperature for 08005 in Fahrenheit and Celsius.")
        .supportedFamilies([.systemSmall])
    }
}
