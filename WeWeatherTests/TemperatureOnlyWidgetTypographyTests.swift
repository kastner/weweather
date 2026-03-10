import XCTest
import WeatherCore

final class TemperatureOnlyWidgetTypographyTests: XCTestCase {
    func testClockStyleUsesRoundedFontWithLargerDigitsAndSmallerUnits() {
        let typography = TemperatureOnlyWidgetTypography.clockStyle

        XCTAssertEqual(typography.fontName, "SF Pro Rounded")
        XCTAssertEqual(typography.primaryValueSize, 60)
        XCTAssertEqual(typography.primaryUnitSize, 34)
        XCTAssertEqual(typography.secondaryValueSize, 36)
        XCTAssertEqual(typography.secondaryUnitSize, 20)
        XCTAssertEqual(typography.weightName, "regular")
    }
}
