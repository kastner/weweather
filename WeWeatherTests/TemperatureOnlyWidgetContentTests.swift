import XCTest
import WeatherCore

final class TemperatureOnlyWidgetContentTests: XCTestCase {
    func testContentUsesOnlyFahrenheitAndCelsiusLines() {
        let content = TemperatureOnlyWidgetContent(model: .preview)

        XCTAssertEqual(content.primaryLine, "54°F")
        XCTAssertEqual(content.secondaryLine, "12°C")
    }

    func testContentKeepsUnavailablePlaceholders() {
        let content = TemperatureOnlyWidgetContent(model: .unavailable)

        XCTAssertEqual(content.primaryLine, "--°F")
        XCTAssertEqual(content.secondaryLine, "--°C")
    }
}
