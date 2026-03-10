import XCTest
@testable import WeatherCore

final class BuildDisplayInfoTests: XCTestCase {
    func testFormatsGitMetadataAndWidgetKind() {
        let info = BuildDisplayInfo(
            metadata: BuildMetadata(
                shortSHA: "cdd8a3f",
                commitSubject: "feat: use clock-style widget typography"
            ),
            widgetKind: "WeWeatherTemperatureWidgetV2",
        )

        XCTAssertEqual(info.shaLine, "Git SHA: cdd8a3f")
        XCTAssertEqual(info.commitLine, "Commit: feat: use clock-style widget typography")
        XCTAssertEqual(info.widgetLine, "Widget kind: WeWeatherTemperatureWidgetV2")
    }

    func testFallsBackWhenGitMetadataIsUnavailable() {
        let info = BuildDisplayInfo(
            metadata: nil,
            widgetKind: "WeWeatherTemperatureWidgetV2"
        )

        XCTAssertEqual(info.shaLine, "Git SHA: unavailable")
        XCTAssertEqual(info.commitLine, "Commit: unavailable")
        XCTAssertEqual(info.widgetLine, "Widget kind: WeWeatherTemperatureWidgetV2")
    }
}
