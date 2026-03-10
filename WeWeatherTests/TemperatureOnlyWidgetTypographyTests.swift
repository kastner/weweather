import XCTest
import WeatherCore

final class TemperatureOnlyWidgetTypographyTests: XCTestCase {
    func testClockStyleUsesCondensedSystemDigits() {
        let typography = TemperatureOnlyWidgetTypography.clockStyle

        XCTAssertEqual(typography.primarySize, 52)
        XCTAssertEqual(typography.secondarySize, 28)
        XCTAssertEqual(typography.primaryWeightName, "bold")
        XCTAssertEqual(typography.secondaryWeightName, "semibold")
        XCTAssertEqual(typography.designName, "default")
        XCTAssertEqual(typography.widthName, "compressed")
        XCTAssertTrue(typography.usesMonospacedDigits)
    }
}
