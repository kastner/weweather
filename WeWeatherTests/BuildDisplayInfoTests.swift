import XCTest
@testable import WeatherCore

final class BuildDisplayInfoTests: XCTestCase {
    func testFormatsBuildDateAndWidgetKind() {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = .gmt
        let buildDate = calendar.date(
            from: DateComponents(
                timeZone: .gmt,
                year: 2026,
                month: 3,
                day: 9,
                hour: 19,
                minute: 0,
                second: 0
            )
        )!

        let info = BuildDisplayInfo(
            buildDate: buildDate,
            widgetKind: "WeWeatherTemperatureWidgetV2",
            timeZone: TimeZone(secondsFromGMT: -4 * 60 * 60) ?? .gmt
        )

        XCTAssertEqual(info.buildLine, "Build: 2026-03-09 15:00:00 GMT-4")
        XCTAssertEqual(info.widgetLine, "Widget kind: WeWeatherTemperatureWidgetV2")
    }

    func testFallsBackWhenBuildDateIsUnavailable() {
        let info = BuildDisplayInfo(
            buildDate: nil,
            widgetKind: "WeWeatherTemperatureWidgetV2"
        )

        XCTAssertEqual(info.buildLine, "Build: unavailable")
        XCTAssertEqual(info.widgetLine, "Widget kind: WeWeatherTemperatureWidgetV2")
    }
}
