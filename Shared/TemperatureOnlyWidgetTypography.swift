public struct TemperatureOnlyWidgetTypography: Sendable, Equatable {
    public let fontName: String
    public let primaryValueSize: Double
    public let primaryUnitSize: Double
    public let secondaryValueSize: Double
    public let secondaryUnitSize: Double
    public let weightName: String

    public static let clockStyle = TemperatureOnlyWidgetTypography(
        fontName: "SF Pro Rounded",
        primaryValueSize: 60,
        primaryUnitSize: 34,
        secondaryValueSize: 36,
        secondaryUnitSize: 20,
        weightName: "regular"
    )
}
