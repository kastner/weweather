import XCTest
@testable import WeatherCore

final class WeatherConditionMapperTests: XCTestCase {
    func testMapsOpenMeteoCloudyCodeToCloudSymbol() {
        let presentation = WeatherConditionMapper.presentation(for: 3)

        XCTAssertEqual(presentation.text, "Cloudy")
        XCTAssertEqual(presentation.symbolName, "cloud.fill")
    }
}
