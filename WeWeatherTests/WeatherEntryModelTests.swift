import XCTest
@testable import WeatherCore

final class WeatherEntryModelTests: XCTestCase {
    func testTemperaturePairShowsRoundedFahrenheitAndCelsius() {
        let model = WeatherEntryModel(
            locationName: "08005",
            conditionText: "Clear",
            symbolName: "sun.max.fill",
            temperatureCelsius: 10.4,
            fetchedAt: .distantPast,
            isStale: false
        )

        XCTAssertEqual(model.temperatureFahrenheit, 51)
        XCTAssertEqual(model.celsiusDisplay, "10°C")
        XCTAssertEqual(model.fahrenheitDisplay, "51°F")
    }

    func testUnavailableModelUsesPlaceholderTemperatureText() {
        XCTAssertNil(WeatherEntryModel.unavailable.temperatureFahrenheit)
        XCTAssertEqual(WeatherEntryModel.unavailable.fahrenheitDisplay, "--°F")
        XCTAssertEqual(WeatherEntryModel.unavailable.celsiusDisplay, "--°C")
    }
}
