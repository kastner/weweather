import Foundation

public enum WeWeatherWidgetIdentity {
    public static let kind = "WeWeatherTemperatureWidgetV2"
}

public struct BuildDisplayInfo: Sendable, Equatable {
    public let buildLine: String
    public let widgetLine: String

    public init(buildDate: Date?, widgetKind: String = WeWeatherWidgetIdentity.kind, timeZone: TimeZone = .current) {
        self.buildLine = "Build: \(Self.formattedBuildDate(buildDate, timeZone: timeZone))"
        self.widgetLine = "Widget kind: \(widgetKind)"
    }

    private static func formattedBuildDate(_ buildDate: Date?, timeZone: TimeZone) -> String {
        guard let buildDate else {
            return "unavailable"
        }

        let formatter = DateFormatter()
        formatter.calendar = Calendar(identifier: .gregorian)
        formatter.locale = Locale(identifier: "en_US_POSIX")
        formatter.timeZone = timeZone
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"

        let secondsFromGMT = timeZone.secondsFromGMT(for: buildDate)
        let offsetHours = secondsFromGMT / 3600
        let offsetSuffix = offsetHours == 0 ? "" : String(format: " GMT%+d", offsetHours)

        return formatter.string(from: buildDate) + offsetSuffix
    }
}
