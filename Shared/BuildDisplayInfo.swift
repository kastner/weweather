import Foundation

public enum WeWeatherWidgetIdentity {
    public static let kind = "WeWeatherTemperatureWidgetV2"
}

public struct BuildMetadata: Sendable, Equatable {
    public static let shortSHAInfoKey = "WeWeatherGitShortSHA"
    public static let commitSubjectInfoKey = "WeWeatherGitCommitSubject"

    public let shortSHA: String
    public let commitSubject: String

    public init(shortSHA: String, commitSubject: String) {
        self.shortSHA = shortSHA
        self.commitSubject = commitSubject
    }

    public static func fromInfoDictionary(_ infoDictionary: [String: Any]?) -> BuildMetadata? {
        guard
            let infoDictionary,
            let shortSHA = infoDictionary[shortSHAInfoKey] as? String,
            let commitSubject = infoDictionary[commitSubjectInfoKey] as? String,
            !shortSHA.isEmpty,
            !commitSubject.isEmpty
        else {
            return nil
        }

        return BuildMetadata(shortSHA: shortSHA, commitSubject: commitSubject)
    }
}

public struct BuildDisplayInfo: Sendable, Equatable {
    public let shaLine: String
    public let commitLine: String
    public let widgetLine: String

    public init(metadata: BuildMetadata?, widgetKind: String = WeWeatherWidgetIdentity.kind) {
        self.shaLine = "Git SHA: \(metadata?.shortSHA ?? "unavailable")"
        self.commitLine = "Commit: \(metadata?.commitSubject ?? "unavailable")"
        self.widgetLine = "Widget kind: \(widgetKind)"
    }
}
