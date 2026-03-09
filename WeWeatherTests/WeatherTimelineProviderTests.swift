import XCTest
@testable import WeatherCore

final class WeatherTimelineProviderTests: XCTestCase {
    func testLoaderUsesFetchedWeatherModel() async {
        let loader = WeatherEntryLoader(
            service: MockWeatherService(result: .success(.preview)),
            cache: InMemoryWeatherCache()
        )

        let result = await loader.load(now: .distantPast)
        let model = result.model

        XCTAssertEqual(model.locationName, "08005")
        XCTAssertEqual(model.fahrenheitDisplay, "54°F")
        XCTAssertEqual(model.celsiusDisplay, "12°C")
        XCTAssertFalse(model.isStale)
    }

    func testLoaderFallsBackToCachedStaleWeatherOnFailure() async {
        let cached = WeatherEntryModel(
            locationName: "08005",
            conditionText: "Rain",
            symbolName: "cloud.rain.fill",
            temperatureCelsius: 8,
            fetchedAt: .distantPast,
            isStale: false
        )
        let loader = WeatherEntryLoader(
            service: MockWeatherService(result: .failure(MockError.failed)),
            cache: InMemoryWeatherCache(model: cached)
        )

        let result = await loader.load(now: .distantPast)
        let model = result.model

        XCTAssertEqual(model.conditionText, "Rain")
        XCTAssertTrue(model.isStale)
    }
}

private struct MockWeatherService: WeatherServiceProtocol {
    let result: Result<WeatherEntryModel, Error>

    func fetchCurrentWeather() async throws -> WeatherEntryModel {
        try result.get()
    }
}

private enum MockError: Error {
    case failed
}

private final class InMemoryWeatherCache: WeatherCaching, @unchecked Sendable {
    private var model: WeatherEntryModel?

    init(model: WeatherEntryModel? = nil) {
        self.model = model
    }

    func load() -> WeatherEntryModel? {
        model
    }

    func save(_ model: WeatherEntryModel) {
        self.model = model
    }
}
