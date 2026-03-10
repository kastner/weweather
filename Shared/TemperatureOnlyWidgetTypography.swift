public struct TemperatureOnlyWidgetTypography: Sendable, Equatable {
    public let primarySize: Double
    public let secondarySize: Double
    public let primaryWeightName: String
    public let secondaryWeightName: String
    public let designName: String
    public let widthName: String
    public let usesMonospacedDigits: Bool

    public static let clockStyle = TemperatureOnlyWidgetTypography(
        primarySize: 52,
        secondarySize: 28,
        primaryWeightName: "bold",
        secondaryWeightName: "semibold",
        designName: "default",
        widthName: "compressed",
        usesMonospacedDigits: true
    )
}
