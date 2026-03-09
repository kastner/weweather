import Foundation

public struct WeatherEntryModel: Codable, Equatable, Sendable {
    public let locationName: String
    public let conditionText: String
    public let symbolName: String
    public let temperatureCelsius: Double?
    public let fetchedAt: Date
    public let isStale: Bool

    public init(
        locationName: String,
        conditionText: String,
        symbolName: String,
        temperatureCelsius: Double?,
        fetchedAt: Date,
        isStale: Bool
    ) {
        self.locationName = locationName
        self.conditionText = conditionText
        self.symbolName = symbolName
        self.temperatureCelsius = temperatureCelsius
        self.fetchedAt = fetchedAt
        self.isStale = isStale
    }
}

public extension WeatherEntryModel {
    static let preview = WeatherEntryModel(
        locationName: "08005",
        conditionText: "Clear",
        symbolName: "sun.max.fill",
        temperatureCelsius: 12,
        fetchedAt: .now,
        isStale: false
    )

    static let unavailable = WeatherEntryModel(
        locationName: "08005",
        conditionText: "Weather unavailable",
        symbolName: "cloud.slash.fill",
        temperatureCelsius: nil,
        fetchedAt: .now,
        isStale: true
    )

    var temperatureFahrenheit: Int? {
        guard let temperatureCelsius else {
            return nil
        }

        return Int((temperatureCelsius * 9 / 5 + 32).rounded())
    }

    var celsiusDisplay: String {
        guard let temperatureCelsius else {
            return "--°C"
        }

        return "\(Int(temperatureCelsius.rounded()))°C"
    }

    var fahrenheitDisplay: String {
        guard let temperatureFahrenheit else {
            return "--°F"
        }

        return "\(temperatureFahrenheit)°F"
    }

    func staleCopy() -> WeatherEntryModel {
        WeatherEntryModel(
            locationName: locationName,
            conditionText: conditionText,
            symbolName: symbolName,
            temperatureCelsius: temperatureCelsius,
            fetchedAt: fetchedAt,
            isStale: true
        )
    }
}
