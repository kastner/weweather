public struct TemperatureOnlyWidgetTypography: Sendable, Equatable {
    public let primaryValueSize: Double
    public let primaryUnitSize: Double
    public let secondaryValueSize: Double
    public let secondaryUnitSize: Double
    public let weightName: String
    public let designName: String
    public let unitBaselineOffset: Double
    public let horizontalSpacing: Double

    public static let clockStyle = TemperatureOnlyWidgetTypography(
        primaryValueSize: 76,
        primaryUnitSize: 24,
        secondaryValueSize: 46,
        secondaryUnitSize: 16,
        weightName: "light",
        designName: "SFProDisplay-Light",
        unitBaselineOffset: 4,
        horizontalSpacing: -2
    )
}
