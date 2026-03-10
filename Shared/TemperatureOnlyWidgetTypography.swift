public struct TemperatureOnlyWidgetTypography: Sendable, Equatable {
    public let primaryValueSize: Double
    public let primaryUnitSize: Double
    public let secondaryValueSize: Double
    public let secondaryUnitSize: Double
    public let weightName: String
    public let designName: String
    public let previewCanvasDimension: Double
    public let unitBaselineOffset: Double
    public let horizontalSpacing: Double

    public static let clockStyle = TemperatureOnlyWidgetTypography(
        primaryValueSize: 76,
        primaryUnitSize: 28,
        secondaryValueSize: 46,
        secondaryUnitSize: 20,
        weightName: "light",
        designName: "SFProDisplay-Light",
        previewCanvasDimension: 170,
        unitBaselineOffset: 0,
        horizontalSpacing: -2
    )
}
