import Foundation

public struct WeatherLoadResult: Sendable {
    public let model: WeatherEntryModel
    public let nextRefresh: Date

    public init(model: WeatherEntryModel, nextRefresh: Date) {
        self.model = model
        self.nextRefresh = nextRefresh
    }
}

public struct WeatherEntryLoader: Sendable {
    private let service: any WeatherServiceProtocol
    private let cache: any WeatherCaching
    private let refreshInterval: TimeInterval

    public init(
        service: any WeatherServiceProtocol,
        cache: any WeatherCaching = WeatherCache(),
        refreshInterval: TimeInterval = 60 * 30
    ) {
        self.service = service
        self.cache = cache
        self.refreshInterval = refreshInterval
    }

    public func load(now: Date) async -> WeatherLoadResult {
        do {
            let model = try await service.fetchCurrentWeather()
            cache.save(model)

            return WeatherLoadResult(
                model: model,
                nextRefresh: now.addingTimeInterval(refreshInterval)
            )
        } catch {
            let fallback = cache.load()?.staleCopy() ?? .unavailable

            return WeatherLoadResult(
                model: fallback,
                nextRefresh: now.addingTimeInterval(refreshInterval)
            )
        }
    }
}
