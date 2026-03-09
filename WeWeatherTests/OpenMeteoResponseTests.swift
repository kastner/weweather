import XCTest
@testable import WeatherCore

final class OpenMeteoResponseTests: XCTestCase {
    func testDecodesCurrentWeatherResponse() throws {
        let data = Data(
            """
            {
              "current": {
                "temperature_2m": 12.2,
                "weather_code": 3
              }
            }
            """.utf8
        )

        let decoded = try JSONDecoder().decode(OpenMeteoResponse.self, from: data)

        XCTAssertEqual(decoded.current.temperature2M, 12.2)
        XCTAssertEqual(decoded.current.weatherCode, 3)
    }
}
