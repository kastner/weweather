public struct TemperatureOnlyWidgetContent: Sendable, Equatable {
    public let primaryValue: String
    public let primaryUnit: String
    public let secondaryValue: String
    public let secondaryUnit: String

    public init(model: WeatherEntryModel) {
        let primaryParts = Self.splitTemperatureDisplay(model.fahrenheitDisplay)
        let secondaryParts = Self.splitTemperatureDisplay(model.celsiusDisplay)

        self.primaryValue = primaryParts.value
        self.primaryUnit = primaryParts.unit
        self.secondaryValue = secondaryParts.value
        self.secondaryUnit = secondaryParts.unit
    }

    private static func splitTemperatureDisplay(_ display: String) -> (value: String, unit: String) {
        guard !display.isEmpty else {
            return (display, "")
        }

        let unit = String(display.suffix(1))
        let value = String(display.dropLast(1))
        return (value, unit)
    }
}
