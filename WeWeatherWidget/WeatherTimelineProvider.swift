import WidgetKit
import WeatherCore

private final class TimelineCompletionBox: @unchecked Sendable {
    let completion: (Timeline<WidgetWeatherEntry>) -> Void

    init(completion: @escaping (Timeline<WidgetWeatherEntry>) -> Void) {
        self.completion = completion
    }
}

struct WeatherTimelineProvider: TimelineProvider {
    private let loader: WeatherEntryLoader

    init(
        service: any WeatherServiceProtocol = OpenMeteoWeatherService(),
        cache: any WeatherCaching = WeatherCache(),
        refreshInterval: TimeInterval = 60 * 30
    ) {
        self.loader = WeatherEntryLoader(
            service: service,
            cache: cache,
            refreshInterval: refreshInterval
        )
    }

    func placeholder(in context: Context) -> WidgetWeatherEntry {
        WidgetWeatherEntry(model: .preview)
    }

    func getSnapshot(in context: Context, completion: @escaping (WidgetWeatherEntry) -> Void) {
        completion(WidgetWeatherEntry(model: .preview))
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<WidgetWeatherEntry>) -> Void) {
        let completionBox = TimelineCompletionBox(completion: completion)
        Task {
            completionBox.completion(await makeTimeline(now: .now))
        }
    }

    func makeTimeline(now: Date) async -> Timeline<WidgetWeatherEntry> {
        let loaded = await loader.load(now: now)

        return Timeline(
            entries: [WidgetWeatherEntry(date: now, model: loaded.model)],
            policy: .after(loaded.nextRefresh)
        )
    }
}
