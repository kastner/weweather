import XCTest
import WeatherCore

final class TemperatureOnlyWidgetTypographyTests: XCTestCase {
    func testClockStyleUsesExplicitSFProDisplayLightWithLargerDigitsAndSmallerUnits() {
        let typography = TemperatureOnlyWidgetTypography.clockStyle

        XCTAssertEqual(typography.primaryValueSize, 76)
        XCTAssertEqual(typography.primaryUnitSize, 24)
        XCTAssertEqual(typography.secondaryValueSize, 46)
        XCTAssertEqual(typography.secondaryUnitSize, 16)
        XCTAssertEqual(typography.weightName, "light")
        XCTAssertEqual(typography.designName, "SFProDisplay-Light")
        XCTAssertEqual(typography.unitBaselineOffset, 4)
        XCTAssertEqual(typography.horizontalSpacing, -2)
    }
}
