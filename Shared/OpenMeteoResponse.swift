import Foundation

public struct OpenMeteoResponse: Decodable, Sendable {
    public struct Current: Decodable, Sendable {
        public let temperature2M: Double
        public let weatherCode: Int

        enum CodingKeys: String, CodingKey {
            case temperature2M = "temperature_2m"
            case weatherCode = "weather_code"
        }
    }

    public let current: Current
}
