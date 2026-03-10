import XCTest
import WeatherCore

final class TemperatureOnlyWidgetTypographyTests: XCTestCase {
    func testClockStyleUsesExplicitSFProDisplayLightWithLargerDigitsAndSmallerUnits() {
        let typography = TemperatureOnlyWidgetTypography.clockStyle

        XCTAssertEqual(typography.primaryValueSize, 76)
        XCTAssertEqual(typography.primaryUnitSize, 28)
        XCTAssertEqual(typography.secondaryValueSize, 46)
        XCTAssertEqual(typography.secondaryUnitSize, 20)
        XCTAssertEqual(typography.weightName, "light")
        XCTAssertEqual(typography.designName, "SFProDisplay-Light")
        XCTAssertEqual(typography.previewCanvasDimension, 170)
        XCTAssertEqual(typography.unitBaselineOffset, 0)
        XCTAssertEqual(typography.horizontalSpacing, -2)
    }
}
