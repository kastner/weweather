import WidgetKit
import WeatherCore

struct WidgetWeatherEntry: TimelineEntry {
    let date: Date
    let model: WeatherEntryModel

    init(date: Date = .now, model: WeatherEntryModel) {
        self.date = date
        self.model = model
    }
}
