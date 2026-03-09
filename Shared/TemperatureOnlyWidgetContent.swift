public struct TemperatureOnlyWidgetContent: Sendable, Equatable {
    public let primaryLine: String
    public let secondaryLine: String

    public init(model: WeatherEntryModel) {
        self.primaryLine = model.fahrenheitDisplay
        self.secondaryLine = model.celsiusDisplay
    }
}
