import XCTest
import WeatherCore

final class TemperatureOnlyWidgetContentTests: XCTestCase {
    func testContentSplitsFahrenheitAndCelsiusIntoValueAndUnit() {
        let content = TemperatureOnlyWidgetContent(model: .preview)

        XCTAssertEqual(content.primaryValue, "54°")
        XCTAssertEqual(content.primaryUnit, "F")
        XCTAssertEqual(content.secondaryValue, "12°")
        XCTAssertEqual(content.secondaryUnit, "C")
    }

    func testContentKeepsUnavailablePlaceholders() {
        let content = TemperatureOnlyWidgetContent(model: .unavailable)

        XCTAssertEqual(content.primaryValue, "--°")
        XCTAssertEqual(content.primaryUnit, "F")
        XCTAssertEqual(content.secondaryValue, "--°")
        XCTAssertEqual(content.secondaryUnit, "C")
    }

    func testPreviewSamplesIncludeCurrentAndUnavailableCards() {
        let samples = TemperatureOnlyWidgetPreviewSample.allCases

        XCTAssertEqual(samples.map(\.title), ["Current", "Unavailable"])
        XCTAssertEqual(samples.map(\.model), [.preview, .unavailable])
    }
}
